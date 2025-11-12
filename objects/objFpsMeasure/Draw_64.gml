fpsSamples++
fpsCount += fps_real
draw_set_font(fnItemText)
draw_set_color(c_white)
draw_set_halign(fa_left)
draw_text_transformed(100, 2000, string(fpsCount/fpsSamples), 1, 1, 0)