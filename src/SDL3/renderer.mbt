// SDL_Renderer related functions

#external
pub type Renderer

pub extern "C" fn Renderer::set_render_draw_color(
  self : Renderer, r : Byte, g : Byte, b : Byte, a : Byte) -> Bool = "SDL_SetRenderDrawColor"

pub extern "C" fn Renderer::render_clear(self : Renderer) -> Bool = "SDL_RenderClear"

pub extern "C" fn Renderer::render_texture(
  self : Renderer, texture : Texture, src : FRect, dst : FRect) -> Bool = "SDL_RenderTexture"

pub extern "C" fn Renderer::render_present(self: Renderer) -> Bool = "SDL_RenderPresent"

pub extern "C" fn Renderer::create_texture_from_surface(
  self : Renderer, surface : Surface) -> Nullable[Texture] = "SDL_CreateTextureFromSurface"

pub extern "C" fn Renderer::set_render_scale(
  self : Renderer, scaleX : Float, scaleY : Float
) -> Bool = "SDL_SetRenderScale"

pub extern "C" fn Renderer::destroy(win : Renderer)  = "SDL_DestroyRenderer"