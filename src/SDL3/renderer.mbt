// SDL_Renderer related functions

#external
pub type Renderer

#borrow(name)
extern "C" fn sdl_create_renderer(window : Window, name : Bytes) -> Renderer = "_SDL_CreateRenderer"

pub fn create_renderer(window : Window, name : String) -> Renderer {
  sdl_create_renderer(window, @encoding.encode(UTF8, name))
}

pub extern "C" fn Renderer::set_render_draw_color(
  self : Renderer, r : Byte, g : Byte, b : Byte, a : Byte) -> Bool = "SDL_SetRenderDrawColor"

pub extern "C" fn Renderer::render_clear(self : Renderer) -> Bool = "SDL_RenderClear"

pub extern "C" fn Renderer::render_texture(
  self : Renderer, texture : Texture, src : Nullable[FRect], dst : Nullable[FRect]) -> Bool = "SDL_RenderTexture"

pub extern "C" fn Renderer::render_present(self: Renderer) -> Bool = "SDL_RenderPresent"

pub extern "C" fn Renderer::create_texture_from_surface(
  self : Renderer, surface : Surface) -> Nullable[Texture] = "SDL_CreateTextureFromSurface"

pub extern "C" fn Renderer::set_render_scale(
  self : Renderer, scaleX : Float, scaleY : Float
) -> Bool = "SDL_SetRenderScale"

pub extern "C" fn Renderer::destroy(self : Renderer)  = "SDL_DestroyRenderer"
pub extern "C" fn Renderer::render_line(
  self : Renderer, x1 : Float, y1 : Float, x2 : Float, y2 : Float) -> Bool = "SDL_RenderLine"

pub extern "C" fn Renderer::set_clip_rect(self : Renderer, rect: Rect) -> Bool = "SDL_SetRenderClipRect"
pub extern "C" fn Renderer::set_vsync(self : Renderer, vsync : Int) -> Bool = "SDL_SetRenderVSync"