function pal_swap_reset()
{
    if (shader_current() != -1)
        shader_reset();
}