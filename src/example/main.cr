require "../libcgltf"
require "../cgltf"

file = "./src/example/test3.glb"
obj = Cgltf.load_file(file)
primitive = obj.meshes.first.primitives.first
primitive.positions.not_nil!
primitive.normals.not_nil!
primitive.texcoords(0)
