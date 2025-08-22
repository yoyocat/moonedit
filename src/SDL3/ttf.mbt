/// SDL3_ttf

pub extern "C" fn ttf_init() -> Bool = "TTF_Init"

#external
pub type Font

pub extern "C" fn Font::close(self : Font) = "TTF_CloseFont"
pub extern "C" fn Font::add_fallback(self : Font, fallback : Font) -> Bool = "TTF_AddFallbackFont"

#borrow(file)
extern "C" fn sdl_open_font(file : Bytes, ptsize : Float) -> Nullable[Font] = "TTF_OpenFont"
pub fn open_font(file : String, ptsize : Float) -> Nullable[Font] {
  sdl_open_font(@encoding.encode(UTF8, file), ptsize)
}

#borrow(text)
extern "C" fn sdl_render_text_lcd(font : Font, text : Bytes, length : UInt, fg : Color, bg : Color) -> Surface = "_TTF_RenderText_LCD"
pub fn render_text_lcd(font : Font, text : String, length : UInt, fg : Color, bg : Color) -> Surface {
  sdl_render_text_lcd(font, @encoding.encode(UTF8, text), length, fg, bg)
}
