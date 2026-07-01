@[Link("cgltf")]
lib LibCgltf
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
  struct Options
    type : Void
    json_token_count : Void
    memory : Void
    file : Void
  end
  struct Extras
    start_offset : Void
    end_offset : Void
    data : Pointer(LibC::Char)
  end
  struct Extension
    name : Pointer(LibC::Char)
    data : Pointer(LibC::Char)
  end
  struct Buffer
    name : Pointer(LibC::Char)
    size : Void
    uri : Pointer(LibC::Char)
    data : Pointer(Void)
    data_free_method : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct MeshoptCompression
    buffer : Pointer(Void)
    offset : Void
    size : Void
    stride : Void
    count : Void
    mode : Void
    filter : Void
    is_khr : Void
  end
  struct BufferView
    name : Pointer(LibC::Char)
    buffer : Pointer(Void)
    offset : Void
    size : Void
    stride : Void
    type : Void
    data : Pointer(Void)
    has_meshopt_compression : Void
    meshopt_compression : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct AccessorSparse
    count : Void
    indices_buffer_view : Pointer(Void)
    indices_byte_offset : Void
    indices_component_type : Void
    values_buffer_view : Pointer(Void)
    values_byte_offset : Void
  end
  struct Accessor
    name : Pointer(LibC::Char)
    component_type : Void
    normalized : Void
    type : Void
    offset : Void
    count : Void
    stride : Void
    buffer_view : Pointer(Void)
    has_min : Void
    min : StaticArray(Void, 16)
    has_max : Void
    max : StaticArray(Void, 16)
    is_sparse : Void
    sparse : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Attribute
    name : Pointer(LibC::Char)
    type : Void
    index : Void
    data : Pointer(Void)
  end
  struct Image
    name : Pointer(LibC::Char)
    uri : Pointer(LibC::Char)
    buffer_view : Pointer(Void)
    mime_type : Pointer(LibC::Char)
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Sampler
    name : Pointer(LibC::Char)
    mag_filter : Void
    min_filter : Void
    wrap_s : Void
    wrap_t : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Texture
    name : Pointer(LibC::Char)
    image : Pointer(Void)
    sampler : Pointer(Void)
    has_basisu : Void
    basisu_image : Pointer(Void)
    has_webp : Void
    webp_image : Pointer(Void)
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct TextureTransform
    offset : StaticArray(Void, 2)
    rotation : Void
    scale : StaticArray(Void, 2)
    has_texcoord : Void
    texcoord : Void
  end
  struct TextureView
    texture : Pointer(Void)
    texcoord : Void
    scale : Void
    has_transform : Void
    transform : Void
  end
  struct PbrMetallicRoughness
    base_color_texture : Void
    metallic_roughness_texture : Void
    base_color_factor : StaticArray(Void, 4)
    metallic_factor : Void
    roughness_factor : Void
  end
  struct PbrSpecularGlossiness
    diffuse_texture : Void
    specular_glossiness_texture : Void
    diffuse_factor : StaticArray(Void, 4)
    specular_factor : StaticArray(Void, 3)
    glossiness_factor : Void
  end
  struct Clearcoat
    clearcoat_texture : Void
    clearcoat_roughness_texture : Void
    clearcoat_normal_texture : Void
    clearcoat_factor : Void
    clearcoat_roughness_factor : Void
  end
  struct Transmission
    transmission_texture : Void
    transmission_factor : Void
  end
  struct Ior
    ior : Void
  end
  struct Specular
    specular_texture : Void
    specular_color_texture : Void
    specular_color_factor : StaticArray(Void, 3)
    specular_factor : Void
  end
  struct Volume
    thickness_texture : Void
    thickness_factor : Void
    attenuation_color : StaticArray(Void, 3)
    attenuation_distance : Void
  end
  struct Sheen
    sheen_color_texture : Void
    sheen_color_factor : StaticArray(Void, 3)
    sheen_roughness_texture : Void
    sheen_roughness_factor : Void
  end
  struct EmissiveStrength
    emissive_strength : Void
  end
  struct Iridescence
    iridescence_factor : Void
    iridescence_texture : Void
    iridescence_ior : Void
    iridescence_thickness_min : Void
    iridescence_thickness_max : Void
    iridescence_thickness_texture : Void
  end
  struct DiffuseTransmission
    diffuse_transmission_texture : Void
    diffuse_transmission_factor : Void
    diffuse_transmission_color_factor : StaticArray(Void, 3)
    diffuse_transmission_color_texture : Void
  end
  struct Anisotropy
    anisotropy_strength : Void
    anisotropy_rotation : Void
    anisotropy_texture : Void
  end
  struct Dispersion
    dispersion : Void
  end
  struct Material
    name : Pointer(LibC::Char)
    has_pbr_metallic_roughness : Void
    has_pbr_specular_glossiness : Void
    has_clearcoat : Void
    has_transmission : Void
    has_volume : Void
    has_ior : Void
    has_specular : Void
    has_sheen : Void
    has_emissive_strength : Void
    has_iridescence : Void
    has_diffuse_transmission : Void
    has_anisotropy : Void
    has_dispersion : Void
    pbr_metallic_roughness : Void
    pbr_specular_glossiness : Void
    clearcoat : Void
    ior : Void
    specular : Void
    sheen : Void
    transmission : Void
    volume : Void
    emissive_strength : Void
    iridescence : Void
    diffuse_transmission : Void
    anisotropy : Void
    dispersion : Void
    normal_texture : Void
    occlusion_texture : Void
    emissive_texture : Void
    emissive_factor : StaticArray(Void, 3)
    alpha_mode : Void
    alpha_cutoff : Void
    double_sided : Void
    unlit : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct MaterialMapping
    variant : Void
    material : Pointer(Void)
    extras : Void
  end
  struct MorphTarget
    attributes : Pointer(Void)
    attributes_count : Void
  end
  struct DracoMeshCompression
    buffer_view : Pointer(Void)
    attributes : Pointer(Void)
    attributes_count : Void
  end
  struct MeshGpuInstancing
    attributes : Pointer(Void)
    attributes_count : Void
  end
  struct Primitive
    type : Void
    indices : Pointer(Void)
    material : Pointer(Void)
    attributes : Pointer(Void)
    attributes_count : Void
    targets : Pointer(Void)
    targets_count : Void
    extras : Void
    has_draco_mesh_compression : Void
    draco_mesh_compression : Void
    mappings : Pointer(Void)
    mappings_count : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Mesh
    name : Pointer(LibC::Char)
    primitives : Pointer(Void)
    primitives_count : Void
    weights : Pointer(Void)
    weights_count : Void
    target_names : Pointer(Pointer(LibC::Char))
    target_names_count : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Node
    name : Pointer(LibC::Char)
    parent : Pointer(Void)
    children : Pointer(Pointer(Void))
    children_count : Void
    skin : Pointer(Void)
    mesh : Pointer(Void)
    camera : Pointer(Void)
    light : Pointer(Void)
    weights : Pointer(Void)
    weights_count : Void
    has_translation : Void
    has_rotation : Void
    has_scale : Void
    has_matrix : Void
    translation : StaticArray(Void, 3)
    rotation : StaticArray(Void, 4)
    scale : StaticArray(Void, 3)
    matrix : StaticArray(Void, 16)
    extras : Void
    has_mesh_gpu_instancing : Void
    mesh_gpu_instancing : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Skin
    name : Pointer(LibC::Char)
    joints : Pointer(Pointer(Void))
    joints_count : Void
    skeleton : Pointer(Void)
    inverse_bind_matrices : Pointer(Void)
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct CameraPerspective
    has_aspect_ratio : Void
    aspect_ratio : Void
    yfov : Void
    has_zfar : Void
    zfar : Void
    znear : Void
    extras : Void
  end
  struct CameraOrthographic
    xmag : Void
    ymag : Void
    zfar : Void
    znear : Void
    extras : Void
  end
  struct Camera
    name : Pointer(LibC::Char)
    type : Void
    data : Union (unnamed at ./../cgltf/cgltf.h:670:2)
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  union Union (unnamed at ./../cgltf/cgltf.h:670:2)
    perspective : Void
    orthographic : Void
  end
  struct Light
    name : Pointer(LibC::Char)
    color : StaticArray(Void, 3)
    intensity : Void
    type : Void
    range : Void
    spot_inner_cone_angle : Void
    spot_outer_cone_angle : Void
    extras : Void
  end
  struct Scene
    name : Pointer(LibC::Char)
    nodes : Pointer(Pointer(Void))
    nodes_count : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct AnimationSampler
    input : Pointer(Void)
    output : Pointer(Void)
    interpolation : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct AnimationChannel
    sampler : Pointer(Void)
    target_node : Pointer(Void)
    target_path : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Animation
    name : Pointer(LibC::Char)
    samplers : Pointer(Void)
    samplers_count : Void
    channels : Pointer(Void)
    channels_count : Void
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct MaterialVariant
    name : Pointer(LibC::Char)
    extras : Void
  end
  struct Asset
    copyright : Pointer(LibC::Char)
    generator : Pointer(LibC::Char)
    version : Pointer(LibC::Char)
    min_version : Pointer(LibC::Char)
    extras : Void
    extensions_count : Void
    extensions : Pointer(Void)
  end
  struct Data
    file_type : Void
    file_data : Pointer(Void)
    file_size : Void
    asset : Void
    meshes : Pointer(Void)
    meshes_count : Void
    materials : Pointer(Void)
    materials_count : Void
    accessors : Pointer(Void)
    accessors_count : Void
    buffer_views : Pointer(Void)
    buffer_views_count : Void
    buffers : Pointer(Void)
    buffers_count : Void
    images : Pointer(Void)
    images_count : Void
    textures : Pointer(Void)
    textures_count : Void
    samplers : Pointer(Void)
    samplers_count : Void
    skins : Pointer(Void)
    skins_count : Void
    cameras : Pointer(Void)
    cameras_count : Void
    lights : Pointer(Void)
    lights_count : Void
    nodes : Pointer(Void)
    nodes_count : Void
    scenes : Pointer(Void)
    scenes_count : Void
    scene : Pointer(Void)
    animations : Pointer(Void)
    animations_count : Void
    variants : Pointer(Void)
    variants_count : Void
    extras : Void
    data_extensions_count : Void
    data_extensions : Pointer(Void)
    extensions_used : Pointer(Pointer(LibC::Char))
    extensions_used_count : Void
    extensions_required : Pointer(Pointer(LibC::Char))
    extensions_required_count : Void
    json : Pointer(LibC::Char)
    json_size : Void
    bin : Pointer(Void)
    bin_size : Void
    memory : Void
    file : Void
  end
  fun parse = cgltf_parse(options : Pointer(Void), data : Pointer(Void), size : Void, out_data : Pointer(Pointer(Void)))
  fun parse_file = cgltf_parse_file(options : Pointer(Void), path : Pointer(LibC::Char), out_data : Pointer(Pointer(Void)))
  fun load_buffers = cgltf_load_buffers(options : Pointer(Void), data : Pointer(Void), gltf_path : Pointer(LibC::Char))
  fun load_buffer_base64 = cgltf_load_buffer_base64(options : Pointer(Void), size : Void, base64 : Pointer(LibC::Char), out_data : Pointer(Pointer(Void)))
  fun decode_string = cgltf_decode_string(string : Pointer(LibC::Char))
  fun decode_uri = cgltf_decode_uri(uri : Pointer(LibC::Char))
  fun validate = cgltf_validate(data : Pointer(Void))
  fun free = cgltf_free(data : Pointer(Void))
  fun node_transform_local = cgltf_node_transform_local(node : Pointer(Void), out_matrix : Pointer(Void))
  fun node_transform_world = cgltf_node_transform_world(node : Pointer(Void), out_matrix : Pointer(Void))
  fun buffer_view_data = cgltf_buffer_view_data(view : Pointer(Void)) : Pointer(Void)
  fun find_accessor = cgltf_find_accessor(prim : Pointer(Void), type : Void, index : Void) : Pointer(Void)
  fun accessor_read_float = cgltf_accessor_read_float(accessor : Pointer(Void), index : Void, out : Pointer(Void), element_size : Void)
  fun accessor_read_uint = cgltf_accessor_read_uint(accessor : Pointer(Void), index : Void, out : Pointer(Void), element_size : Void)
  fun accessor_read_index = cgltf_accessor_read_index(accessor : Pointer(Void), index : Void)
  fun num_components = cgltf_num_components(type : Void)
  fun component_size = cgltf_component_size(component_type : Void)
  fun calc_size = cgltf_calc_size(type : Void, component_type : Void)
  fun accessor_unpack_floats = cgltf_accessor_unpack_floats(accessor : Pointer(Void), out : Pointer(Void), float_count : Void)
  fun accessor_unpack_indices = cgltf_accessor_unpack_indices(accessor : Pointer(Void), out : Pointer(Void), out_component_size : Void, index_count : Void)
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
