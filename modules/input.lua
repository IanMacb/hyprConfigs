---------------
---- INPUT ----
---------------

hl.config({
    input = {
        --Keyboard
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",
        
        repeat_rate = 50,
        repeat_delay = 350,

        --Mouse
        follow_mouse = 1,
        sensitivity = 0, -- -1.0 - 1.0
        
        touchpad = {
            natural_scroll = true,
            scroll_factor = 0.6,
            middle_button_emulation = true,
            
        },

        touchdevice = {
            transform = 0,
        }
    },
})

hl.device({
    name = "mx-anywhere-3s-mouse",
    sensitivity = -0.8
})

hl.config({
    gestures ={
        workspace_swipe_use_r = true
    }
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = "special",
    workspace_name = "scratchpad"
})
