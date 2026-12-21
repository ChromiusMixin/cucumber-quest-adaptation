function pal_swap_set(arg0, arg1, arg2)
{
    var _swapper = global.retro_pal_swapper;
    
    if (arg1 == 0)
        exit;
    
    var _mode = 0;
    
    if (!arg2)
    {
        if (_swapper.html5)
        {
            shader_set(_swapper.html5_sprite);
            _mode = 1;
        }
        else
        {
            shader_set(_swapper.shader);
        }
        
        var _tex = sprite_get_texture(arg0, 0);
        var _UVs = sprite_get_uvs(arg0, 0);
        texture_set_stage(_swapper.texture[_mode], _tex);
        var _texel_x = texture_get_texel_width(_tex);
        var _texel_y = texture_get_texel_height(_tex);
        var _texel_hx = _texel_x * 0.5;
        var _texel_hy = _texel_y * 0.5;
        shader_set_uniform_f(_swapper.texel_size[_mode], _texel_x, _texel_y);
        shader_set_uniform_f(_swapper.uvs[_mode], _UVs[0] + _texel_hx, _UVs[1] + _texel_hy, _UVs[2], _UVs[3]);
        shader_set_uniform_f(_swapper.index[_mode], arg1);
    }
    else
    {
        if (_swapper.html5)
        {
            shader_set(_swapper.html5_surface);
            _mode = 2;
        }
        else
        {
            shader_set(_swapper.shader);
        }
        
        var _tex = surface_get_texture(arg0);
        texture_set_stage(_swapper.texture[_mode], _tex);
        var _texel_x = texture_get_texel_width(_tex);
        var _texel_y = texture_get_texel_height(_tex);
        var _texel_hx = _texel_x * 0.5;
        var _texel_hy = _texel_y * 0.5;
        shader_set_uniform_f(_swapper.texel_size[_mode], _texel_x, _texel_y);
        shader_set_uniform_f(_swapper.uvs[_mode], _texel_hx, _texel_hy, 1 + _texel_hx, 1 + _texel_hy);
        shader_set_uniform_f(_swapper.index[_mode], arg1);
    }
}