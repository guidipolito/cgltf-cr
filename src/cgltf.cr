require "./libcgltf"

module Cgltf
  def self.load_file(filepath)
    data_ptr = Pointer(LibCgltf::Data).null
    options = LibCgltf::Options.new
    options.type = LibCgltf::FileType::Glb
    options.memory = LibCgltf::MemoryOptions.new
    options.file = LibCgltf::FileOptions.new

    LibCgltf.parse_file(
      pointerof(options),
      filepath,
      pointerof(data_ptr)
    )

    LibCgltf.load_buffers(pointerof(options), data_ptr, filepath)

    Cgltf.new(data_ptr.value, filepath)
  end

  class Cgltf
    @data : LibCgltf::Data
    @filepath : String
    def initialize(@data, @filepath)
    end

    def scenes
      objs = [] of Scene
      @data.scenes_count.times do |i|
        objs << Scene.new(@data.scenes[i])
      end
      objs
    end

    def meshes
      objs = [] of Mesh
      @data.meshes_count.times do |i|
        objs << Mesh.new(@data.meshes[i])
      end
      objs
    end
  end

  class Scene
    @data : LibCgltf::Scene
    def initialize(@data)end

    def name
      String.new @data.name
    end

    def nodes
      objs = [] of Node
      @data.nodes_count.times do |i|
        objs << Node.new(@data.nodes[i])
      end
      objs
    end
  end

  class Mesh
    @data : LibCgltf::Mesh
    def initialize(@data)end

    def name
      String.new @data.name
    end

    def primitives
      objs = [] of Primitive
      @data.primitives_count.times do |i|
        objs << Primitive.new(@data.primitives[i])
      end
      objs
    end
  end

  class Primitive
    @data : LibCgltf::Primitive
    def initialize(@data)end

    def attributes
      objs = [] of Attribute
      @data.attributes_count.times do |i|
        objs << Attribute.new @data.attributes[i]
      end
      objs
    end

    def indices
      accessor = Accessor.new @data.indices
      accessor.unpack
    end

    def positions
      unpack_attr "POSITION"
    end

    def normals
      unpack_attr "NORMAL"
    end

    def texcoords(i = 0)
      unpack_attr "TEXCOORD_"+i.to_s
    end

    def colors(i = 0)
      unpack_attr "COLOR_"+i.to_s
    end

    def unpack_attr(name : String)
      attr = attributes.find{ |attr| attr.name == name}
      return nil if attr.nil?
      attr.data.unpack
    end

    def triangle?
      @data.type == LibCgltf::PrimitiveType::Triangles
    end
  end

  class Attribute
    @data : LibCgltf::Attribute
    def initialize(@data)
    end

    def name
      return nil if @data.name.null?
      String.new @data.name
    end

    def index
      @data.index
    end

    def data()
      Accessor.new @data.data
    end

    def type()
      @data.type
    end
  end

  class Accessor
    @ptr : LibCgltf::Accessor*
    def initialize(@ptr)
    end

    def name
      return nil if @ptr.value.name.null?
      String.new @ptr.value.name
    end

    def offset
      @ptr.value.offset
    end

    def unpack_floats()
      num = LibCgltf.accessor_unpack_floats(@ptr, Pointer(Float32).null, 0)

      p @ptr.value.component_type
      array = Array(Float32).new(num, 0.0_f32)
      LibCgltf.accessor_unpack_floats(@ptr, array.to_unsafe, num)

      array
    end

    def unpack_indices(type : T.class) forall T
      num = LibCgltf.accessor_unpack_floats(@ptr, Pointer(Void).null, 0)
      array = Array(T).new(num, 0)
      num.times do |i|
        v =  LibCgltf.accessor_read_index(@ptr, i)
        case type
        when Int8.class
          v = v.to_i8
        when UInt8.class
          v = v.to_u8
        when Int16.class
          v = v.to_i16
        when UInt16.class
          v = v.to_u16
        when Int32.class
          v = v.to_i32
        when UInt32.class
          v = v.to_u32
        end
        array[i] = v.as(T)
      end
      array
    end

    def unpack
      type =  @ptr.value.component_type
      case type
      when LibCgltf::ComponentType::R8
        return unpack_indices(Int8)
      when LibCgltf::ComponentType::R8U
        return unpack_indices(UInt8)
      when LibCgltf::ComponentType::R16
        return unpack_indices(Int16)
      when LibCgltf::ComponentType::R16U
        return unpack_indices(UInt16)
      when LibCgltf::ComponentType::R32U
        return unpack_indices(UInt32)
      when LibCgltf::ComponentType::R32F
        return unpack_floats()
      end
      return [] of Int8
    end

    def count
      @ptr.value.count
    end

    def buffer_view
      BufferView.new @ptr.value.buffer_view
    end

    def type
      @ptr.value.type
    end
  end

  class Node
    @ptr : LibCgltf::Node*
    def initialize(@ptr)
    end

    def name
      String.new @ptr.value.name
    end

    def parent
      ptr = @ptr.value.parent
      return nil if ptr.is_a? Pointer(Void)

      Node.new ptr
    end

    def mesh
      mesh_ptr = @ptr.value.mesh
      return nil if mesh_ptr.is_a? Pointer(Void)
      Mesh.new mesh_ptr
    end

    def children
      objs = [] of Node
      @data.children_count.times do |i|
        objs << Node.new(@data.children[i])
      end
      objs
    end

    def has_translation?
      @ptr.value.has_translation
    end
    def has_rotation?
      @ptr.value.has_rotation
    end
    def has_scale?
      @ptr.value.has_scale
    end
    def has_matrix?
      @ptr.value.has_matrix
    end
  end

  class Skin
    @ptr : LibCgltf::Skin*
    def initialize(@ptr)
    end
  end

  class Image
    @ptr : LibCgltf::Image*
    def initialize(@ptr)
    end
  end

  class Buffer
    @ptr : LibCgltf::Buffer*
    def initialize(@ptr)
    end

    def data
      Slice.new(
        @ptr.value.data.as(UInt8*),
        size
      )
    end

    def size
      @ptr.value.size
    end

    def name
      String.new @ptr.value.name
    end
  end

  class BufferView
    @ptr : LibCgltf::BufferView*
    def initialize(@ptr)
    end

    def buffer
      Buffer.new @ptr.value.buffer
    end

    def name
      String.new @ptr.value.name
    end
  end
end
