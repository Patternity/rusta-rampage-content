// Three stages of a very bad January morning. No new drawing primitives.
let COAT = rgb(0.82, 0.13, 0.2);
let DARK_COAT = rgb(0.61, 0.09, 0.16);
let FUR = rgb(0.99, 0.96, 0.89);
let SKIN = rgb(0.98, 0.72, 0.55);
let BOOTS = rgb(0.19, 0.14, 0.22);
let SHORTS = rgb(0.54, 0.78, 0.93);

fn outlined_ell(g, x, y, rx, ry, c) {
    g.ell(x, y, rx + 3.5, ry + 3.5, INK);
    g.ell(x, y, rx, ry, c);
}

fn outlined_limb(g, a, b, w, c) {
    g.line(a, b, w + 7, INK);
    g.line(a, b, w, c);
}

fn draw(g, mood) {
    let time = mood.time;
    let stage = if mood.rage < 0.34 { 1 } else if mood.rage < 0.67 { 2 } else { 3 };
    let hic = max(0.0, (time * 3.4).sin());
    let sway = (time * 5.0).sin() * (if stage == 1 { 1.7 } else { 5.4 });
    g.layer("legs");
    for s in [-1, 1] {
        let step = (time * (if stage == 3 { 17.0 } else { 8.0 }) + s * PI / 2.0).sin() * 8.0;
        outlined_limb(g, [s * 25, 53], [s * 32 + step, 81], 17, if stage == 3 { SKIN } else { COAT });
        if stage == 3 {
            outlined_ell(g, s * 32 + step, 83, 16, 8, SKIN);
        } else {
            outlined_ell(g, s * 32 + step, 83, 19, 10, BOOTS);
        }
    }

    g.layer("arms");
    for s in [-1, 1] {
        let wave = (time * (if stage == 3 { 15.0 } else { 5.0 }) + s).sin() * (if stage == 3 { 15.0 } else { 6.0 });
        let hand_y = 32 + wave;
        outlined_limb(g, [s * 44, 5], [s * 65, hand_y], 22, if stage == 3 { SKIN } else { COAT });
        if stage < 3 { outlined_ell(g, s * 63, hand_y - 4, 13, 9, FUR); }
        outlined_ell(g, s * 69, hand_y + 7, 12, 12, if stage == 3 { SKIN } else { DARK_COAT });
    }

    g.layer("belly");
    let belly = g.moved(sway, 2).rotated(if stage == 1 { 0.025 } else { (time * 4.0).sin() * 0.12 });
    outlined_ell(belly, 0, 27, 55, 43, if stage == 3 { SKIN } else { COAT });
    if stage < 3 {
        belly.ell(-20, 14, 20, 12, fade(WHITE, 0.08));
        belly.slab(0, 42, 105, 13, FUR);
        if stage == 1 {
            belly.slab(0, 14, 10, 52, FUR);
            belly.slab(0, 39, 104, 13, BOOTS);
            belly.slab(0, 39, 24, 19, GOLD);
            belly.rect(0, 39, 12, 9, BOOTS);
        } else {
            belly.moved(-13, 5).rotated(-0.15).slab(0, 0, 10, 52, FUR);
            belly.moved(8, 41).rotated(0.21).slab(0, 0, 102, 12, BOOTS);
            belly.moved(12, 42).rotated(0.21).slab(0, 0, 24, 18, GOLD);
            belly.circ(12, 18, 3.5, GOLD);
            belly.circ(18, 30, 3.5, GOLD);
        }
    } else {
        belly.circ(0, 25, 4, INK);
        belly.ell(0, 52, 48, 23, INK);
        belly.ell(0, 50, 45, 21, SHORTS);
        belly.slab(0, 37, 91, 8, FUR);
        belly.line([0, 47], [0, 69], 3, fade(INK, 0.35));
        for x in [-27, 24] {
            belly.circ(x - 4, 51, 5, RED);
            belly.circ(x + 4, 51, 5, RED);
            belly.tri([x - 9, 52], [x + 9, 52], [x, 65], RED);
        }
    }

    // The engine adds its usual eyes and mouth at the fixed face anchors.
    g.layer("head");
    outlined_ell(g, -37, -32, 11, 13, SKIN);
    outlined_ell(g, 37, -32, 11, 13, SKIN);
    outlined_ell(g, 0, -31, 40, 35, SKIN);
    outlined_ell(g, 0, -4, 34, 24, FUR);
    outlined_ell(g, -22, -9, 15, 17, FUR);
    outlined_ell(g, 22, -9, 15, 17, FUR);
    g.ell(-15, -16, 16, 9, WHITE);
    g.ell(15, -16, 16, 9, WHITE);
    g.ell(-28, -29, 8, 5, fade(RED, 0.25 + 0.17 * stage));
    g.ell(28, -29, 8, 5, fade(RED, 0.25 + 0.17 * stage));
    let nose = if stage == 1 { rgb(0.91, 0.29, 0.24) } else { rgb(1.0, 0.08, 0.15) };
    outlined_ell(g, 0, -27, 8 + stage * 1.8, 7 + stage * 1.5, nose);
    g.ell(-3, -30, 3, 2, fade(WHITE, 0.65));

    g.layer("hat");
    let hat = g.moved(0, -55).rotated(if stage == 1 { -0.02 } else if stage == 2 { 0.32 } else { -0.36 });
    hat.tri([-43, 4], [43, 4], [15, -53], INK);
    hat.tri([-37, 1], [37, 1], [15, -46], COAT);
    outlined_limb(hat, [15, -42], [40, -30], 15, COAT);
    hat.slab(0, 1, 88, 14, FUR);
    outlined_ell(hat, 44, -30 + hic * 4, 11, 11, FUR);

    // Cartoon hiccup bubbles; no game state is altered by the drawing.
    if stage < 3 && hic > 0.75 {
        g.circ(49 + hic * 8, -38 - hic * 11, 6, fade(FUR, 0.65));
        g.circ(66 + hic * 5, -55 - hic * 12, 3.5, fade(FUR, 0.45));
    }
}
