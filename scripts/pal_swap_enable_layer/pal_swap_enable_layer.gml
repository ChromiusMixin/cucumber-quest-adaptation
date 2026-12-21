function pal_swap_enable_layer(arg0)
{
    if (!layer_exists(arg0))
        exit;
    
    var _data = 
    {
        sprite: undefined,
        index: undefined,
        is_surf: undefined
    };
    layer_script_begin(arg0, function()
    {
        if (event_type == ev_draw)
        {
            var _id = ds_priority_delete_min(global.retro_pal_swapper.layer_priority);
            var _data = ds_map_find_value(global.retro_pal_swapper.layer_map, _id);
            
            if (_data == "<undefined>")
                exit;
            
            pal_swap_set(_data.sprite, _data.index, _data.is_surf);
            ds_priority_add(global.retro_pal_swapper.layer_temp_priority, _id, layer_get_depth(_id));
        }
    });
    layer_script_end(arg0, function()
    {
        if (event_type == ev_draw)
        {
            pal_swap_reset();
            
            if (ds_priority_empty(global.retro_pal_swapper.layer_priority))
            {
                ds_priority_copy(global.retro_pal_swapper.layer_priority, global.retro_pal_swapper.layer_temp_priority);
                ds_priority_clear(global.retro_pal_swapper.layer_temp_priority);
            }
        }
    });
    ds_map_set(global.retro_pal_swapper.layer_map, arg0, _data);
    ds_priority_add(global.retro_pal_swapper.layer_priority, arg0, layer_get_depth(arg0));
}