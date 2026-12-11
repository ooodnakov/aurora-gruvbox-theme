// Gruvbox Terminal — quiet visual hooks. No animation, no noise.

// A faint warm wash from the accent color at the top of the canvas.
fn paint_background(w, h, time, theme) {
    let wash = if h < 320.0 { h * 0.5 } else { 180.0 };
    [
        #{
            type: "gradient",
            x: 0.0,
            y: 0.0,
            w: w,
            h: wash,
            from: theme.accent + "0A",
            to: theme.bg + "00",
        },
    ]
}

// One subtle highlight on the top edge of the chrome bars.
fn paint_chrome(w, h, time, theme) {
    [
        #{
            type: "line",
            x1: 0.0,
            y1: 0.5,
            x2: w,
            y2: 0.5,
            width: 1.0,
            color: theme.text + "0D",
        },
    ]
}

// Hovered cards get a thin accent ring and an inner top highlight.
fn paint_card_overlay(w, h, hovered, installed, theme) {
    if !hovered {
        return [];
    }
    let r = theme.radius;
    if r > 8 {
        r = 8;
    }
    [
        #{
            type: "rect_stroke",
            x: 0.5,
            y: 0.5,
            w: w - 1.0,
            h: h - 1.0,
            radius: r,
            width: 1.0,
            color: theme.accent + "30",
        },
        #{
            type: "rect",
            x: 1.0,
            y: 1.0,
            w: w - 2.0,
            h: 1.0,
            radius: 0,
            color: theme.text + "0A",
        },
    ]
}
