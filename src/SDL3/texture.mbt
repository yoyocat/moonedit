#external
pub type Texture

pub extern "C" fn Texture::destroy(self : Texture)  = "SDL_DestroyTexture"
#borrow(w, h)
pub extern "C" fn Texture::get_size(self : Texture, w : Ref[Float], h : Ref[Float]) -> Bool = "SDL_GetTextureSize"