/// @description  Android: used to prevent accidental back and forth touchscreen/gamepad switching
if (objProgram.device_info & DEVICE_OS_ANDROID) {
    sttandroid_input_set_any_pressed_handled(true);
}

