function i_ex(instance) {
	if is_string(instance) instance = asset_get_index(instance)
    if (instance > 0)
        return instance_exists(instance);
    else
        return false;
}
