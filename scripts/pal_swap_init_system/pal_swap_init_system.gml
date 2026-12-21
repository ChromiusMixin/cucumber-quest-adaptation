function pal_swap_init_system(arg0, arg1, arg2)
{
    var _swapper = 
    {
        shader: -4,
        html5: false,
        html5_sprite: -4,
        html5_surface: -4,
        texel_size: [0],
        uvs: [0],
        index: [0],
        texture: [0],
        layer_priority: 0,
        layer_temp_priority: 0,
        layer_map: 0,
        
        cleanup: function()
        {
            ds_priority_destroy(layer_priority);
            ds_priority_destroy(layer_temp_priority);
            ds_map_destroy(layer_map);
        }
    };
    _swapper.html5 = false;
    
    if (!_swapper.html5)
    {
        _swapper.shader = arg0;
        _swapper.texel_size[0] = shader_get_uniform(arg0, "u_pixelSize");
        _swapper.uvs[0] = shader_get_uniform(arg0, "u_Uvs");
        _swapper.index[0] = shader_get_uniform(arg0, "u_paletteId");
        _swapper.texture[0] = shader_get_sampler_index(arg0, "u_palTexture");
    }
    else
    {
        if (arg1 == undefined || arg2 == undefined)
        {
            show_message("Must provide pal_swap_init_system() with 2 additional arguments for HTML5 Compatible Sprite and Surface Shaders");
            game_end();
        }
        
        _swapper.html5_sprite = arg1;
        _swapper.html5_surface = arg2;
        _swapper.texel_size[1] = shader_get_uniform(arg1, "u_pixelSize");
        _swapper.uvs[1] = shader_get_uniform(arg1, "u_Uvs");
        _swapper.index[1] = shader_get_uniform(arg1, "u_paletteId");
        _swapper.texture[1] = shader_get_sampler_index(arg1, "u_palTexture");
        _swapper.texel_size[2] = shader_get_uniform(arg2, "u_pixelSize");
        _swapper.uvs[2] = shader_get_uniform(arg2, "u_Uvs");
        _swapper.index[2] = shader_get_uniform(arg2, "u_paletteId");
        _swapper.texture[2] = shader_get_sampler_index(arg2, "u_palTexture");
    }
    
    _swapper.layer_priority = ds_priority_create();
    _swapper.layer_temp_priority = ds_priority_create();
    _swapper.layer_map = ds_map_create();
    global.retro_pal_swapper = _swapper;
}