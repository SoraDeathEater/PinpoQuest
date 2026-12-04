function scr_drawOutlinedText(_x, _y, _text, _outlineColor, _textColor, _outlineSize) {
    // Draw the outline
    draw_set_color(_outlineColor);

    for (var _ox = -_outlineSize; _ox <= _outlineSize; _ox++) {
        for (var _oy = -_outlineSize; _oy <= _outlineSize; _oy++) {
            if (_ox != 0 || _oy != 0) {
                draw_text(_x + _ox, _y + _oy, _text);
            }
        }
    }

    // Draw the main text over the outline
    draw_set_color(_textColor);
    draw_text(_x, _y, _text);
}