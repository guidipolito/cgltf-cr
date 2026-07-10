require "../cgltf"

file = "./test.glb"

data_ptr = Pointer(LibCgltf::Data).null

options = LibCgltf::Options.new
options.type = LibCgltf::FileType::Glb
options.memory = LibCgltf::MemoryOptions.new
options.file = LibCgltf::FileOptions.new

result = LibCgltf.parse_file(
  pointerof(options),
  file,
  pointerof(data_ptr)
)

p result

if result == LibCgltf::Result::Success
  data = data_ptr.value
  #p data
  meshes = data.meshes
  p meshes
  att =  meshes[0].primitives[0].attributes[1]
  p String.new att.name
  data =  att.data
  p data.value.count
end
