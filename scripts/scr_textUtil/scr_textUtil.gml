global.compileIconTextDef = [false, " ", spr_tutorialkeyspecial]
function scr_compileIconText(_inputFind)
{
	var _arr = [["U", "up"], ["D", "down"], ["L", "left"], ["R", "right"], ["Q", "attack"], ["J", "jump"], ["G", "slap"], ["T", "taunt"], ["S", "start"]]
	var _arrl = array_length(_arr), i = 0
	for (; i < _arrl; i++)
	{
		if _arr[i][0] == _inputFind
		{
			_inputFind = _arr[i][1]
			break
		}
	}
	if i == _arrl return global.compileIconTextDef
	var _prioritizeInput = global.gamepadConnected, _index = -1
	var _input = variable_struct_get(global.inputMap, (_prioritizeInput ? "p" : "k") + $"-{_inputFind}")
    if array_length(_input) <= 0 return global.compileIconTextDef
	_input = _input[0]
	_arr = _prioritizeInput ? [[32769, 0], [32770, 1], [32771, 2], [32772, 3], [32773, 4], [32774, 5], [32776, 6], [32775, 7], [32779, 8], [32780, 9], [32781, 10], [32784, 11], [32782, 12], [32783, 13], [32778, 14], [32777, 15], ["joyLL", 0], ["joyLR", 1], ["joyLU", 2], ["joyLD", 3], ["joyRL", 4], ["joyRR", 5], ["joyRU", 6], ["joyRD", 7]] : [[40, 4], [39, 5], [38, 3], [37, 6], [32, 2], [17, 1], [27, 7], [16, 0]]
	_arrl = array_length(_arr)
	for (i = 0; i < _arrl; i++)
	{
		if _arr[i][0] == _input
		{
			_index = i
			break
		}
	}
	if _prioritizeInput
		return  _index != -1 ? [true, _arr[_index][1], is_string(_arr[_index][0]) ? global.joystickSpr : global.buttonSpr] : global.compileIconTextDef
	else
		return [_index != -1, _index != -1 ? _arr[_index][1] : chr(_input), spr_tutorialkeyspecial]
}

global.textCache = ds_map_create()
function parse_textEX(arg0, arg1, arg2)
{
    var _stringArr = [], _lines = [], _line = 0, _lX = 0, _lY = 0, _effect = -4
    for (var i = 1; i <= string_length(arg0); i++)
    {
        var _letter = string_char_at(arg0, i)
		if _letter == " "
		{
			var _word = ""
			for (var c = i + 1; c <= string_length(arg0); c++)
			{
				var _lt = string_char_at(arg0, c)
				if _lt == " " || _lt == "#" || _lt == "[" break
				_word += _lt
			}
			if _lX + string_width(_word) >= arg1
			{
				array_push(_lines, _lX)
				_line += 1
				_lX = 0
				_lY += arg2
			}
		}
        var _str = [0, _letter, _lX, _lY, _lX, _lY, _effect, _line, -4]
        switch _letter
        {
            case "#":
                array_push(_lines, _lX)
                _line += 1
                _lX = 0
                _lY += arg2
                break
            case "[":
                var containedStr = "", c = i + 1
				// would freeze game if didn't end (using "while true")
				// could happen in exploitive lang mods
				// v
                while c <= string_length(arg0) //while true
                {
                    var _lt = string_char_at(arg0, c)
                    if _lt == "]"
                    {
                        i = c
                        break
                    }
                    containedStr += _lt
                    c++
                }
                if string_starts_with(containedStr, "global.")
                {
                    _str[1] = variable_global_get(string_delete(containedStr, 0, 7))
                    _lX += string_width(_str[1]) + 1
                    array_push(_stringArr, _str)
                }
                else
                {
                    switch containedStr
                    {
                        case "L": case "R": case "U": case "D": case "G": case "Q": case "J": case "T": case "S":
                            _str[0] = 1
                            _str[8] = scr_compileIconText(containedStr)
                            _lX += 32 //sprite_get_width(_str[8][2])
							// ^ just do 32 cuz they dont change size IDIOT BURGER
                            array_push(_stringArr, _str)
                            break
                        case "wave": case "wave2": case "wave2nshake": case "shake":
                            _effect = containedStr
                            break
                        case "clear":
                            _effect = -4
                            break
                    }
                }
                break
            default:
                if !(_lX == 0 && _letter == " ")
                    _lX += string_width(_letter)
                array_push(_stringArr, _str)
                break
        }
    }
    array_push(_lines, _lX)
    return [_stringArr, _lines, _lY]
}

function draw_textEX(arg0, arg1, arg2, arg3 = -1)
{
	var _pFont = draw_get_font(), _pTxt = $"{arg2}_{_pFont}", _textCache = -4
    if !ds_map_exists(global.textCache, _pTxt)
	{
		_textCache = parse_textEX(arg2, arg3 >= 0 ? arg3 : string_width(arg2), string_height("ABCDEFGHIJKLMNOPQRSTUVWXYZ"))
		ds_map_add(global.textCache, _pTxt, _textCache)
	}
	else
		_textCache = ds_map_find_value(global.textCache, _pTxt)
	var _stringArr = _textCache[0], _lines = _textCache[1]
    var _pHAlign = draw_get_halign(), _pVAlign = draw_get_valign(), _pColor = draw_get_color()
    draw_set_halign(fa_left)
    draw_set_valign(fa_top)
    for (var i = 0; i < array_length(_stringArr); i++)
    {
        var _lDat = _stringArr[i]
        var _XX = arg0 + _lDat[2] - (_lines[_lDat[7]] * (_pHAlign / 2)), _YY = arg1 + _lDat[3] - (1 * (_pVAlign * 0.5))
            
        switch _lDat[6]
        {
            case "shake":
                _XX += irandom_range(-1, 1)
                _YY += irandom_range(-1, 1)
                break
            case "wave":
                _YY += irandom_range(-1, 1)
                break
			case "wave2":
                _XX += cos(_lDat[4]/50+current_time/250)*4
                _YY += sin(_lDat[4]/50+current_time/250)*8
                break
			case "wave2nshake":
                _XX += cos(_lDat[4]/50+current_time/250)*4 + irandom_range(-1, 1)
                _YY += sin(_lDat[4]/50+current_time/250)*8 + irandom_range(-1, 1)
                break
        }
        if _lDat[0]
		{
			if _lDat[8][0]
				draw_sprite(_lDat[8][2], _lDat[8][1], _XX - 8, _YY + 2)
			else
			{
				draw_sprite(spr_tutorialkey, 0, _XX - 8, _YY + 2)
				draw_set_colour(c_black)
				draw_set_font(global.npcfont)
				draw_text(_XX, _YY - 6, _lDat[8][1])
				draw_set_colour(_pColor)
				draw_set_font(_pFont)
			}
		}
		else
			draw_text(_XX, _YY, _lDat[1])
	}
	draw_set_halign(_pHAlign)
	draw_set_valign(_pVAlign)
}

function text_clear(arg0 = "")
{
    if (arg0 != "")
        ds_map_delete(global.textCache, arg0)
    else
        ds_map_clear(global.textCache)
}
