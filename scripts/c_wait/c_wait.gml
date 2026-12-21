function c_wait(frames) { c_cmd("wait", frames, 0, 0, 0) }

function c_wait_seconds(seconds) { c_wait(seconds * room_speed) }