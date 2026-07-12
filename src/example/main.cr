require "../libcgltf"
require "../cgltf"

file = "./src/example/test3.glb"
puts "Loading file"
obj = Cgltf.load_file(file)
p obj.scenes.first.name
#p obj.meshes.first.primitives.first.attributes.first.data.buffer_view.buffer.data
#p obj.meshes.first.primitives.first.attributes.first.name
#p obj.meshes.first.primitives.first.attributes.first.data.unpack_floats
#p obj.meshes.first.primitives.first.indices.unpack
#p obj.meshes.first.primitives.first.indices.buffer_view.buffer.data
pri = obj.meshes.first.primitives.first
p pri.positions.not_nil!.size
p pri.normals.not_nil!.size
p pri.texcoords(0)
