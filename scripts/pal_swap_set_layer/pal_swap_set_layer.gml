function pal_swap_set_layer(arg0, arg1, arg2, arg3)
{
    var _data = ds_map_find_value(global.retro_pal_swapper.layer_map, arg2);
    
    if (_data == undefined)
        exit;
    
    ds_map_set(global.retro_pal_swapper.layer_map, arg2, 
    {
        sprite: arg0,
        index: arg1,
        is_surf: arg3
    });
}