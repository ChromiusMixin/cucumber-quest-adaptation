function pal_swap_layer_init()
{
    ds_map_clear(global.retro_pal_swapper.layer_map);
    ds_priority_clear(global.retro_pal_swapper.layer_priority);
    ds_priority_clear(global.retro_pal_swapper.layer_temp_priority);
}