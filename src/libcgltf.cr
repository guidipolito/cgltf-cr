@[Link("cgltf", ldflags: "-L#{__DIR__}/../cgltf_build/build/ -lcgltf -Wl,-rpath,#{__DIR__}/../cgltf_build/build")]
lib LibCgltf
  alias Size = LibC::SizeT
  alias Bool = Int32
  alias Int = Int32
  alias Float = LibC::Float
  struct MemoryOptions
    alloc_func : (Pointer(Void), Void -> Pointer(Void))
    free_func : (Pointer(Void), Pointer(Void) -> Void)
    user_data : Pointer(Void)
  end
  struct FileOptions
    read : (Pointer(MemoryOptions), Pointer(FileOptions), Pointer(LibC::Char), Pointer(Void), Pointer(Pointer(Void)) -> Void)
    release : (Pointer(MemoryOptions), Pointer(FileOptions), Pointer(Void), Void -> Void)
    user_data : Pointer(Void)
  end
  enum FileType
    Invalid
    Gltf
    Glb
    MaxEnum
  end
  struct Options
    type : FileType
    json_token_count : Size
    memory : MemoryOptions
    file : FileOptions
  end
  struct Extras
    start_offset : Size
    end_offset : Size
    data : Pointer(LibC::Char)
  end
  struct Extension
    name : Pointer(LibC::Char)
    data : Pointer(LibC::Char)
  end
  enum DataFreeMethod
    None
    FileRelease
    MemoryFree
    MaxEnum
  end
  struct Buffer
    name : Pointer(LibC::Char)
    size : Size
    uri : Pointer(LibC::Char)
    data : Pointer(Void)
    data_free_method : DataFreeMethod
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  enum MeshoptCompressionMode
    Invalid
    Attributes
    Triangles
    Indices
    MaxEnum
  end
  struct MeshoptCompression
    buffer : Pointer(Void)
    offset : Size
    size : Size
    stride : Size
    count : Size
    mode : MeshoptCompressionMode
    filter : MeshoptCompressionFilter
    is_khr : Bool
  end
  enum MeshoptCompressionFilter
    None
    Octahedral
    Quaternion
    Exponential
    Color
    MaxEnum
  end
  enum BufferViewType
    Invalid
    Indices
    Vertices
    MaxEnum
  end
  struct BufferView
    name : Pointer(LibC::Char)
    buffer : Pointer(Buffer)
    offset : Size
    size : Size
    stride : Size
    type : BufferViewType
    data : Pointer(Void)
    has_meshopt_compression : Bool
    meshopt_compression : MeshoptCompression
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  enum ComponentType
    Invalid
    R8
    R8U
    R16
    R16U
    R32U
    R32F
    MaxEnum
  end
  struct AccessorSparse
    count : Size
    indices_buffer_view : Pointer(Void)
    indices_byte_offset : Size
    indices_component_type : ComponentType
    values_buffer_view : Pointer(Void)
    values_byte_offset : Size
  end
  struct Accessor
    name : Pointer(LibC::Char)
    component_type : ComponentType
    normalized : Bool
    type : Size
    offset : Size
    count : Size
    stride : Size
    buffer_view : Pointer(BufferView)
    has_min : Bool
    min : StaticArray(Void, 16)
    has_max : Bool
    max : StaticArray(Void, 16)
    is_sparse : Bool
    sparse : AccessorSparse
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  enum AttributeType
    Invalid
    Position
    Normal
    Tangent
    Texcoord
    Color
    Joints
    Weights
    Custom
    MaxEnum
  end
  struct Attribute
    name : Pointer(LibC::Char)
    type : AttributeType
    index : Int
    data : Pointer(Accessor)
  end
  struct Image
    name : Pointer(LibC::Char)
    uri : Pointer(LibC::Char)
    buffer_view : Pointer(Void)
    mime_type : Pointer(LibC::Char)
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  enum FilterType
    Undefined = 0
    Nearest = 9728
    Linear = 9729
    NearestMipmapNearest = 9984
    LinearMipmapNearest = 9985
    NearestMipmapLinear = 9986
    LinearMipmapLinear = 9987
  end
  enum WrapMode
    ClampToEdge = 33071
    MirroredRepeat = 33648
    Repeat = 10497
  end
  struct Sampler
    name : Pointer(LibC::Char)
    mag_filter : FilterType
    min_filter : FilterType
    wrap_s : WrapMode
    wrap_t : WrapMode
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct Texture
    name : Pointer(LibC::Char)
    image : Pointer(Void)
    sampler : Pointer(Void)
    has_basisu : Bool
    basisu_image : Pointer(Void)
    has_webp : Bool
    webp_image : Pointer(Void)
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct TextureTransform
    offset : StaticArray(Void, 2)
    rotation : Float
    scale : StaticArray(Void, 2)
    has_texcoord : Bool
    texcoord : Int
  end
  struct TextureView
    texture : Pointer(Void)
    texcoord : Int
    scale : Float
    has_transform : Bool
    transform : TextureTransform
  end
  struct PbrMetallicRoughness
    base_color_texture : TextureView
    metallic_roughness_texture : TextureView
    base_color_factor : StaticArray(Void, 4)
    metallic_factor : Float
    roughness_factor : Float
  end
  struct PbrSpecularGlossiness
    diffuse_texture : TextureView
    specular_glossiness_texture : TextureView
    diffuse_factor : StaticArray(Void, 4)
    specular_factor : StaticArray(Void, 3)
    glossiness_factor : Float
  end
  struct Clearcoat
    clearcoat_texture : TextureView
    clearcoat_roughness_texture : TextureView
    clearcoat_normal_texture : TextureView
    clearcoat_factor : Float
    clearcoat_roughness_factor : Float
  end
  struct Transmission
    transmission_texture : TextureView
    transmission_factor : Float
  end
  struct Ior
    ior : Float
  end
  struct Specular
    specular_texture : TextureView
    specular_color_texture : TextureView
    specular_color_factor : StaticArray(Void, 3)
    specular_factor : Float
  end
  struct Volume
    thickness_texture : TextureView
    thickness_factor : Float
    attenuation_color : StaticArray(Void, 3)
    attenuation_distance : Float
  end
  struct Sheen
    sheen_color_texture : TextureView
    sheen_color_factor : StaticArray(Void, 3)
    sheen_roughness_texture : TextureView
    sheen_roughness_factor : Float
  end
  struct EmissiveStrength
    emissive_strength : Float
  end
  struct Iridescence
    iridescence_factor : Float
    iridescence_texture : TextureView
    iridescence_ior : Float
    iridescence_thickness_min : Float
    iridescence_thickness_max : Float
    iridescence_thickness_texture : Float
  end
  struct DiffuseTransmission
    diffuse_transmission_texture : TextureView
    diffuse_transmission_factor : Float
    diffuse_transmission_color_factor : StaticArray(Void, 3)
    diffuse_transmission_color_texture : TextureView
  end
  struct Anisotropy
    anisotropy_strength : Float
    anisotropy_rotation : Float
    anisotropy_texture : TextureView
  end
  struct Dispersion
    dispersion : Float
  end
  struct Material
    name : Pointer(LibC::Char)
    has_pbr_metallic_roughness : Bool
    has_pbr_specular_glossiness : Bool
    has_clearcoat : Bool
    has_transmission : Bool
    has_volume : Bool
    has_ior : Bool
    has_specular : Bool
    has_sheen : Bool
    has_emissive_strength : Bool
    has_iridescence : Bool
    has_diffuse_transmission : Bool
    has_anisotropy : Bool
    has_dispersion : Bool
    pbr_metallic_roughness : PbrMetallicRoughness
    pbr_specular_glossiness : PbrSpecularGlossiness
    clearcoat : Clearcoat
    ior : Ior
    specular : Specular
    sheen : Sheen
    transmission : Transmission
    volume : Volume
    emissive_strength : EmissiveStrength
    iridescence : Iridescence
    diffuse_transmission : DiffuseTransmission
    anisotropy : Anisotropy
    dispersion : Dispersion
    normal_texture : TextureView
    occlusion_texture : TextureView
    emissive_texture : TextureView
    emissive_factor : StaticArray(Void, 3)
    alpha_mode : AlphaMode
    alpha_cutoff : Float
    double_sided : Bool
    unlit : Bool
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
 enum AlphaMode
    Opaque = 0
    Mask   = 1
    Blend  = 2
  end
  struct MaterialMapping
    variant : Size
    material : Pointer(Void)
    extras : Extras
  end
  struct MorphTarget
    attributes : Pointer(Void)
    attributes_count : Size
  end
  struct DracoMeshCompression
    buffer_view : Pointer(Void)
    attributes : Pointer(Void)
    attributes_count : Size
  end
  struct MeshGpuInstancing
    attributes : Pointer(Void)
    attributes_count : Size
  end
  enum PrimitiveType
    Invalid         = 0
    Points          = 1
    Lines           = 2
    LineLoop        = 3
    LineStrip       = 4
    Triangles       = 5
    TriangleStrip   = 6
    TriangleFan     = 7
  end
  struct Primitive
    type : PrimitiveType
    indices : Pointer(Accessor)
    material : Pointer(Material)
    attributes : Pointer(Attribute)
    attributes_count : Size
    targets : Pointer(MorphTarget)
    targets_count : Size
    extras : Extras
    has_draco_mesh_compression : Bool
    draco_mesh_compression : DracoMeshCompression
    mappings : Pointer(MaterialMapping)
    mappings_count : Size
    extensions_count : Size
    extensions : Pointer(Extension)
  end
  struct Mesh
    name : Pointer(LibC::Char)
    primitives : Pointer(Primitive)
    primitives_count : Size
    weights : Pointer(Void)
    weights_count : Size
    target_names : Pointer(Pointer(LibC::Char))
    target_names_count : Size
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Extension)
  end
  struct Node
    name : Pointer(LibC::Char)
    parent : Pointer(Void)
    children : Pointer(Pointer(Void))
    children_count : Size
    skin : Pointer(Void)
    mesh : Pointer(Void)
    camera : Pointer(Void)
    light : Pointer(Void)
    weights : Pointer(Void)
    weights_count : Size
    has_translation : Bool
    has_rotation : Bool
    has_scale : Bool
    has_matrix : Bool
    translation : StaticArray(Void, 3)
    rotation : StaticArray(Void, 4)
    scale : StaticArray(Void, 3)
    matrix : StaticArray(Void, 16)
    extras : Extras
    has_mesh_gpu_instancing : Bool
    mesh_gpu_instancing : Bool
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct Skin
    name : Pointer(LibC::Char)
    joints : Pointer(Pointer(Void))
    joints_count : Size
    skeleton : Pointer(Void)
    inverse_bind_matrices : Pointer(Void)
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct CameraPerspective
    has_aspect_ratio : Bool
    aspect_ratio : Float
    yfov : Float
    has_zfar : Bool
    zfar : Float
    znear : Float
    extras : Extras
  end
  struct CameraOrthographic
    xmag : Float
    ymag : Float
    zfar : Float
    znear : Float
    extras : Extras
  end

  union CameraData
    perspective : CameraPerspective
    orthographic : CameraOrthographic
  end
  enum CameraType
    Invalid      = 0
    Perspective  = 1
    Orthographic = 2
  end
  struct Camera
    name : Pointer(LibC::Char)
    type : CameraType
    data : CameraData
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  enum LightType
    Invalid      = 0
    Directional  = 1
    Point        = 2
    Spot         = 3
  end
  struct Light
    name : Pointer(LibC::Char)
    color : StaticArray(Void, 3)
    intensity : Float
    type : LightType
    range : Float
    spot_inner_cone_angle : Float
    spot_outer_cone_angle : Float
    extras : Extras
  end
  struct Scene
    name : Pointer(LibC::Char)
    nodes : Pointer(Pointer(Node))
    nodes_count : Size
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
   enum InterpolationType
    Linear       = 0
    Step         = 1
    CubicSpline  = 2
  end
  struct AnimationSampler
    input : Pointer(Void)
    output : Pointer(Void)
    interpolation : InterpolationType
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct AnimationChannel
    sampler : Pointer(Void)
    target_node : Pointer(Void)
    target_path : Node
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct Animation
    name : Pointer(LibC::Char)
    samplers : Pointer(Void)
    samplers_count : Size
    channels : Pointer(Void)
    channels_count : Size
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct MaterialVariant
    name : Pointer(LibC::Char)
    extras : Extras
  end
  struct Asset
    copyright : Pointer(LibC::Char)
    generator : Pointer(LibC::Char)
    version : Pointer(LibC::Char)
    min_version : Pointer(LibC::Char)
    extras : Extras
    extensions_count : Size
    extensions : Pointer(Void)
  end
  struct Data
    file_type : FileType
    file_data : Pointer(Void)
    file_size : Size
    asset : Asset
    meshes : Pointer(Mesh)
    meshes_count : Size
    materials : Pointer(Material)
    materials_count : Size
    accessors : Pointer(Accessor)
    accessors_count : Size
    buffer_views : Pointer(BufferView)
    buffer_views_count : Size
    buffers : Pointer(Buffer)
    buffers_count : Size
    images : Pointer(Image)
    images_count : Size
    textures : Pointer(Texture)
    textures_count : Size
    samplers : Pointer(Sampler)
    samplers_count : Size
    skins : Pointer(Skin)
    skins_count : Size
    cameras : Pointer(Camera)
    cameras_count : Size
    lights : Pointer(Light)
    lights_count : Size
    nodes : Pointer(Node)
    nodes_count : Size
    scenes : Pointer(Scene)
    scenes_count : Size
    scene : Pointer(Void)
    animations : Pointer(Animation)
    animations_count : Size
    variants : Pointer(MaterialVariant)
    variants_count : Size
    extras : Extras
    data_extensions_count : Size
    data_extensions : Pointer(Extension)
    extensions_used : Pointer(Pointer(LibC::Char))
    extensions_used_count : Size
    extensions_required : Pointer(Pointer(LibC::Char))
    extensions_required_count : Size
    json : Pointer(LibC::Char)
    json_size : Size
    bin : Pointer(Void)
    bin_size : Size
    memory : MemoryOptions
    file : FileOptions
  end
  enum Result
    Success         = 0
    DataTooShort    = 1
    UnknownFormat   = 2
    InvalidJson     = 3
    InvalidGltf     = 4
    InvalidOptions  = 5
    FileNotFound    = 6
    IoError         = 7
    OutOfMemory     = 8
    LegacyGltf      = 9
  end
  fun parse = cgltf_parse(options : Pointer(Void), data : Pointer(Void), size : Size, out_data : Pointer(Pointer(Data))) : Result
  fun parse_file = cgltf_parse_file(options : Pointer(Void), path : Pointer(LibC::Char), out_data : Pointer(Pointer(Data))) : Result
  fun load_buffers = cgltf_load_buffers(options : Pointer(Void), data : Pointer(LibCgltf::Data), gltf_path : Pointer(LibC::Char)) : Result
  fun load_buffer_base64 = cgltf_load_buffer_base64(options : Pointer(Void), size : Size, base64 : Pointer(LibC::Char), out_data : Pointer(Pointer(Data))) : Result
  fun decode_string = cgltf_decode_string(string : Pointer(LibC::Char))
  fun decode_uri = cgltf_decode_uri(uri : Pointer(LibC::Char))
  fun validate = cgltf_validate(data : Pointer(Void))
  fun free = cgltf_free(data : Pointer(Void))
  fun node_transform_local = cgltf_node_transform_local(node : Pointer(Void), out_matrix : Pointer(Void))
  fun node_transform_world = cgltf_node_transform_world(node : Pointer(Void), out_matrix : Pointer(Void))
  fun buffer_view_data = cgltf_buffer_view_data(view : Pointer(Void)) : Pointer(Void)
  fun find_accessor = cgltf_find_accessor(prim : Pointer(Void), type : AttributeType, index : Int) : Pointer(Void)
  fun accessor_read_float = cgltf_accessor_read_float(accessor : Pointer(Void), index : Int, out : Pointer(Void), element_size : Size)
  fun accessor_read_uint = cgltf_accessor_read_uint(accessor : Pointer(Void), index : Int, out : Pointer(Void), element_size : Size)
  fun accessor_read_index = cgltf_accessor_read_index(accessor : Pointer(Void), index : Int) : Size
  enum Type
    Invalid = 0
    Scalar  = 1
    Vec2    = 2
    Vec3    = 3
    Vec4    = 4
    Mat2    = 5
    Mat3    = 6
    Mat4    = 7
  end
  fun num_components = cgltf_num_components(type : Type)
  fun component_size = cgltf_component_size(component_type : ComponentType)
  fun calc_size = cgltf_calc_size(type : Type, component_type : ComponentType)
  fun accessor_unpack_floats = cgltf_accessor_unpack_floats(accessor : Pointer(Void), out : Pointer(Void), float_count : Size) : Size
  fun accessor_unpack_indices = cgltf_accessor_unpack_indices(accessor : Pointer(Void), out : Pointer(Void), out_component_size : Size, index_count : Size) : Size
  fun copy_extras_json = cgltf_copy_extras_json(data : Pointer(Void), extras : Pointer(Void), dest : Pointer(LibC::Char), dest_size : Pointer(Void))
  fun mesh_index = cgltf_mesh_index(data : Pointer(Void), object : Pointer(Void))
  fun material_index = cgltf_material_index(data : Pointer(Void), object : Pointer(Void))
  fun accessor_index = cgltf_accessor_index(data : Pointer(Void), object : Pointer(Void))
  fun buffer_view_index = cgltf_buffer_view_index(data : Pointer(Void), object : Pointer(Void))
  fun buffer_index = cgltf_buffer_index(data : Pointer(Void), object : Pointer(Void))
  fun image_index = cgltf_image_index(data : Pointer(Void), object : Pointer(Void))
  fun texture_index = cgltf_texture_index(data : Pointer(Void), object : Pointer(Void))
  fun sampler_index = cgltf_sampler_index(data : Pointer(Void), object : Pointer(Void))
  fun skin_index = cgltf_skin_index(data : Pointer(Void), object : Pointer(Void))
  fun camera_index = cgltf_camera_index(data : Pointer(Void), object : Pointer(Void))
  fun light_index = cgltf_light_index(data : Pointer(Void), object : Pointer(Void))
  fun node_index = cgltf_node_index(data : Pointer(Void), object : Pointer(Void))
  fun scene_index = cgltf_scene_index(data : Pointer(Void), object : Pointer(Void))
  fun animation_index = cgltf_animation_index(data : Pointer(Void), object : Pointer(Void))
  fun animation_sampler_index = cgltf_animation_sampler_index(animation : Pointer(Void), object : Pointer(Void))
  fun animation_channel_index = cgltf_animation_channel_index(animation : Pointer(Void), object : Pointer(Void))
end
