function scr_roomname(arg0)
{
    roomname = " ";
    
    if (arg0 == 0)
        roomname = "---";

	if (arg0 == room_test_field)
        roomname = "Debug Kingdom - Test"
    
    return roomname;
}
