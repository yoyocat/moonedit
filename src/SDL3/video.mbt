#external
pub type Window
pub impl Ptr for Window

#borrow(title)
extern "C" fn sdl_create_window(
  title : Bytes, width : Int, height : Int, flags : WindowFlags) -> Window = "SDL_CreateWindow"

pub fn create_window(title : String, w : Int, h : Int, flags : WindowFlags) -> Window {
  sdl_create_window(@encoding.encode(UTF8, title), w, h, flags)
}

pub extern "C" fn create_window_with_properties(props : PropertiesID) -> Nullable[Window] = "SDL_CreateWindowWithProperties"

pub extern "C" fn Window::destroy(self : Window)  = "SDL_DestroyWindow"
pub extern "C" fn Window::hide(self : Window)  = "SDL_HideWindow"
pub extern "C" fn Window::show(self : Window)  = "SDL_ShowWindow"
pub extern "C" fn Window::set_position(self : Window, x : Int, y : Int) -> Bool = "SDL_SetWindowPosition"
pub extern "C" fn Window::set_opacity(self : Window, opacity : Float) -> Bool = "SDL_SetWindowOpacity"
