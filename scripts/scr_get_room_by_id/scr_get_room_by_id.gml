function scr_get_room_by_id(arg0)
{
    var room_id = arg0;
    var rooms = scr_get_room_list();
    
    if (room_id < 9999)
    {
        room_index = room_id;
        var room_offset = room_index;
        
        if (room_index < 9999)
            room_offset = room_index;
        
        room_id = room_offset;
    }
    
    var room_index = 0;
    
    for (var i = 0; i < array_length_1d(rooms); i++)
    {
        if (rooms[i].room_id == room_id)
        {
            room_index = rooms[i].room_index;
            break;
        }
    }
    
    return room_index;
}

function scr_get_id_by_room_index(arg0)
{
    var room_index = arg0;
    var rooms = scr_get_room_list();
    var room_id = ROOM_INITIALIZE;
    
    for (var i = 0; i < array_length_1d(rooms); i++)
    {
        if (rooms[i].room_index == room_index)
        {
            room_id = rooms[i].room_id;
            break;
        }
    }
    
    return room_id;
}

function scr_room(arg0, arg1) constructor
{
    room_index = arg0;
    room_id = arg1;
}

function scr_get_room_list()
{
    var idsarr = [new scr_room(room_empty, 1), new scr_room(room_man, 2), new scr_room(room_test_field, 3)];
    return idsarr;
}
