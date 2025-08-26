pub(all) enum InitFlags {
  INIT_AUDIO    =  0x00000010  ///**< `INIT_AUDIO` implies `INIT_EVENTS` */
  INIT_VIDEO    =  0x00000020  ///**< `INIT_VIDEO` implies `INIT_EVENTS`, should be initialized on the main thread */
  INIT_JOYSTICK =  0x00000200  ///**< `INIT_JOYSTICK` implies `INIT_EVENTS` */
  INIT_HAPTIC   =  0x00001000
  INIT_GAMEPAD  =  0x00002000  ///**< `INIT_GAMEPAD` implies `INIT_JOYSTICK` */
  INIT_EVENTS   =  0x00004000
  INIT_SENSOR   =  0x00008000  ///**< `INIT_SENSOR` implies `INIT_EVENTS` */
  INIT_CAMERA   =  0x00010000  ///**< `INIT_CAMERA` implies `INIT_EVENTS` */
}

pub(all) enum EventType {
    EVENT_FIRST     = 0     ///**< Unused (do not remove) */

    //* Application events */
    EVENT_QUIT           = 0x100 ///**< User-requested quit */

    //* These application events have special meaning on iOS and Android, see README-ios.md and README-android.md for details */
    EVENT_TERMINATING      //**< The application is being terminated by the OS. This event must be handled in a callback set with AddEventWatch().
                                  // Called on iOS in applicationWillTerminate()
                                  // Called on Android in onDestroy()
                                
    EVENT_LOW_MEMORY       //**< The application is low on memory, free memory if possible. This event must be handled in a callback set with AddEventWatch().
                                  // Called on iOS in applicationDidReceiveMemoryWarning()
                                  // Called on Android in onTrimMemory()
                                
    EVENT_WILL_ENTER_BACKGROUND //**< The application is about to enter the background. This event must be handled in a callback set with AddEventWatch().
                                    // Called on iOS in applicationWillResignActive()
                                    // Called on Android in onPause()
                                
    EVENT_DID_ENTER_BACKGROUND //**< The application did enter the background and may not get CPU for some time. This event must be handled in a callback set with AddEventWatch().
                                    // Called on iOS in applicationDidEnterBackground()
                                    // Called on Android in onPause()
                                
    EVENT_WILL_ENTER_FOREGROUND //**< The application is about to enter the foreground. This event must be handled in a callback set with AddEventWatch().
                                    // Called on iOS in applicationWillEnterForeground()
                                    // Called on Android in onResume()
                                
    EVENT_DID_ENTER_FOREGROUND //**< The application is now interactive. This event must be handled in a callback set with AddEventWatch().
                                    // Called on iOS in applicationDidBecomeActive()
                                    // Called on Android in onResume()
                                

    EVENT_LOCALE_CHANGED  //**< The user's locale preferences have changed. */

    EVENT_SYSTEM_THEME_CHANGED //**< The system theme changed */

    //* Display events */
    //* 0x150 was DISPLAYEVENT reserve the number for sdl2-compat */
    EVENT_DISPLAY_ORIENTATION = 0x151   //**< Display orientation has changed to data1 */
    EVENT_DISPLAY_ADDED                 //**< Display has been added to the system */
    EVENT_DISPLAY_REMOVED               //**< Display has been removed from the system */
    EVENT_DISPLAY_MOVED                 //**< Display has changed position */
    EVENT_DISPLAY_DESKTOP_MODE_CHANGED  //**< Display has changed desktop mode */
    EVENT_DISPLAY_CURRENT_MODE_CHANGED  //**< Display has changed current mode */
    EVENT_DISPLAY_CONTENT_SCALE_CHANGED //**< Display has changed content scale */

    //* Window events */
    //* 0x200 was WINDOWEVENT, reserve the number for sdl2-compat */
    //* 0x201 was SYSWMEVENT, reserve the number for sdl2-compat */
    EVENT_WINDOW_SHOWN = 0x202      //**< Window has been shown */
    EVENT_WINDOW_HIDDEN             //**< Window has been hidden */
    EVENT_WINDOW_EXPOSED            //**< Window has been exposed and should be redrawn, and can be redrawn directly from event watchers for this event.
                                            // data1 is 1 for live-resize expose events, 0 otherwise. */
    EVENT_WINDOW_MOVED              //**< Window has been moved to data1, data2 */
    EVENT_WINDOW_RESIZED            //**< Window has been resized to data1xdata2 */
    EVENT_WINDOW_PIXEL_SIZE_CHANGED //**< The pixel size of the window has changed to data1xdata2 */
    EVENT_WINDOW_METAL_VIEW_RESIZED //**< The pixel size of a Metal view associated with the window has changed */
    EVENT_WINDOW_MINIMIZED          //**< Window has been minimized */
    EVENT_WINDOW_MAXIMIZED          //**< Window has been maximized */
    EVENT_WINDOW_RESTORED           //**< Window has been restored to normal size and position */
    EVENT_WINDOW_MOUSE_ENTER        //**< Window has gained mouse focus */
    EVENT_WINDOW_MOUSE_LEAVE        //**< Window has lost mouse focus */
    EVENT_WINDOW_FOCUS_GAINED       //**< Window has gained keyboard focus */
    EVENT_WINDOW_FOCUS_LOST         //**< Window has lost keyboard focus */
    EVENT_WINDOW_CLOSE_REQUESTED    //**< The window manager requests that the window be closed */
    EVENT_WINDOW_HIT_TEST           //**< Window had a hit test that wasn't HITTEST_NORMAL */
    EVENT_WINDOW_ICCPROF_CHANGED    //**< The ICC profile of the window's display has changed */
    EVENT_WINDOW_DISPLAY_CHANGED    //**< Window has been moved to display data1 */
    EVENT_WINDOW_DISPLAY_SCALE_CHANGED  //**< Window display scale has been changed */
    EVENT_WINDOW_SAFE_AREA_CHANGED  //**< The window safe area has been changed */
    EVENT_WINDOW_OCCLUDED           //**< The window has been occluded */
    EVENT_WINDOW_ENTER_FULLSCREEN   //**< The window has entered fullscreen mode */
    EVENT_WINDOW_LEAVE_FULLSCREEN   //**< The window has left fullscreen mode */
    EVENT_WINDOW_DESTROYED          //**< The window with the associated ID is being or has been destroyed. If this message is being handled
                                           // in an event watcher, the window handle is still valid and can still be used to retrieve any properties
                                           // associated with the window. Otherwise, the handle has already been destroyed and all resources
                                           // associated with it are invalid */
    EVENT_WINDOW_HDR_STATE_CHANGED  //**< Window HDR properties have changed */

    //* Keyboard events */
    EVENT_KEY_DOWN        = 0x300  //**< Key pressed */
    EVENT_KEY_UP                   //**< Key released */
    EVENT_TEXT_EDITING             //**< Keyboard text editing (composition) */
    EVENT_TEXT_INPUT               //**< Keyboard text input */
    EVENT_KEYMAP_CHANGED           //**< Keymap changed due to a system event such as an
                                          // input language or keyboard layout change. */
    EVENT_KEYBOARD_ADDED           //**< A new keyboard has been inserted into the system */
    EVENT_KEYBOARD_REMOVED         //**< A keyboard has been removed */
    EVENT_TEXT_EDITING_CANDIDATES  //**< Keyboard text editing candidates */

    //* Mouse events */
    EVENT_MOUSE_MOTION    = 0x400  //**< Mouse moved */
    EVENT_MOUSE_BUTTON_DOWN        //**< Mouse button pressed */
    EVENT_MOUSE_BUTTON_UP          //**< Mouse button released */
    EVENT_MOUSE_WHEEL              //**< Mouse wheel motion */
    EVENT_MOUSE_ADDED              //**< A new mouse has been inserted into the system */
    EVENT_MOUSE_REMOVED            //**< A mouse has been removed */

    //* Joystick events */
    EVENT_JOYSTICK_AXIS_MOTION  = 0x600  //**< Joystick axis motion */
    EVENT_JOYSTICK_BALL_MOTION           //**< Joystick trackball motion */
    EVENT_JOYSTICK_HAT_MOTION            //**< Joystick hat position change */
    EVENT_JOYSTICK_BUTTON_DOWN           //**< Joystick button pressed */
    EVENT_JOYSTICK_BUTTON_UP             //**< Joystick button released */
    EVENT_JOYSTICK_ADDED                 //**< A new joystick has been inserted into the system */
    EVENT_JOYSTICK_REMOVED               //**< An opened joystick has been removed */
    EVENT_JOYSTICK_BATTERY_UPDATED       //**< Joystick battery level change */
    EVENT_JOYSTICK_UPDATE_COMPLETE       //**< Joystick update is complete */

    //* Gamepad events */
    EVENT_GAMEPAD_AXIS_MOTION  = 0x650  //**< Gamepad axis motion */
    EVENT_GAMEPAD_BUTTON_DOWN           //**< Gamepad button pressed */
    EVENT_GAMEPAD_BUTTON_UP             //**< Gamepad button released */
    EVENT_GAMEPAD_ADDED                 //**< A new gamepad has been inserted into the system */
    EVENT_GAMEPAD_REMOVED               //**< A gamepad has been removed */
    EVENT_GAMEPAD_REMAPPED              //**< The gamepad mapping was updated */
    EVENT_GAMEPAD_TOUCHPAD_DOWN         //**< Gamepad touchpad was touched */
    EVENT_GAMEPAD_TOUCHPAD_MOTION       //**< Gamepad touchpad finger was moved */
    EVENT_GAMEPAD_TOUCHPAD_UP           //**< Gamepad touchpad finger was lifted */
    EVENT_GAMEPAD_SENSOR_UPDATE         //**< Gamepad sensor was updated */
    EVENT_GAMEPAD_UPDATE_COMPLETE       //**< Gamepad update is complete */
    EVENT_GAMEPAD_STEAM_HANDLE_UPDATED   //**< Gamepad Steam handle has changed */

    //* Touch events */
    EVENT_FINGER_DOWN      = 0x700 
    EVENT_FINGER_UP 
    EVENT_FINGER_MOTION 
    EVENT_FINGER_CANCELED 

    //* 0x800, 0x801, and 0x802 were the Gesture events from SDL2. Do not reuse these values! sdl2-compat needs them! */

    //* Clipboard events */
    EVENT_CLIPBOARD_UPDATE = 0x900  //**< The clipboard or primary selection changed */

    //* Drag and drop events */
    EVENT_DROP_FILE        = 0x1000  //**< The system requests a file open */
    EVENT_DROP_TEXT                 //**< text/plain drag-and-drop event */
    EVENT_DROP_BEGIN                //**< A new set of drops is beginning (NULL filename) */
    EVENT_DROP_COMPLETE             //**< Current set of drops is now complete (NULL filename) */
    EVENT_DROP_POSITION             //**< Position while moving over the window */

    //* Audio hotplug events */
    EVENT_AUDIO_DEVICE_ADDED = 0x1100  //**< A new audio device is available */
    EVENT_AUDIO_DEVICE_REMOVED         //**< An audio device has been removed. */
    EVENT_AUDIO_DEVICE_FORMAT_CHANGED  //**< An audio device's format has been changed by the system. */

    //* Sensor events */
    EVENT_SENSOR_UPDATE = 0x1200     //**< A sensor was updated */

    //* Pressure-sensitive pen events */
    EVENT_PEN_PROXIMITY_IN = 0x1300  //**< Pressure-sensitive pen has become available */
    EVENT_PEN_PROXIMITY_OUT          //**< Pressure-sensitive pen has become unavailable */
    EVENT_PEN_DOWN                   //**< Pressure-sensitive pen touched drawing surface */
    EVENT_PEN_UP                     //**< Pressure-sensitive pen stopped touching drawing surface */
    EVENT_PEN_BUTTON_DOWN            //**< Pressure-sensitive pen button pressed */
    EVENT_PEN_BUTTON_UP              //**< Pressure-sensitive pen button released */
    EVENT_PEN_MOTION                 //**< Pressure-sensitive pen is moving on the tablet */
    EVENT_PEN_AXIS                   //**< Pressure-sensitive pen angle/pressure/etc changed */

    //* Camera hotplug events */
    EVENT_CAMERA_DEVICE_ADDED = 0x1400  //**< A new camera device is available */
    EVENT_CAMERA_DEVICE_REMOVED         //**< A camera device has been removed. */
    EVENT_CAMERA_DEVICE_APPROVED        //**< A camera device has been approved for use by the user. */
    EVENT_CAMERA_DEVICE_DENIED          //**< A camera device has been denied for use by the user. */

    //* Render events */
    EVENT_RENDER_TARGETS_RESET = 0x2000 //**< The render targets have been reset and their contents need to be updated */
    EVENT_RENDER_DEVICE_RESET //**< The device has been reset and all textures need to be recreated */
    EVENT_RENDER_DEVICE_LOST //**< The device has been lost and can't be recovered. */

    //* Reserved events for private platforms */
    EVENT_PRIVATE0 = 0x4000
    EVENT_PRIVATE1
    EVENT_PRIVATE2
    EVENT_PRIVATE3

    //* Internal events */
    EVENT_POLL_SENTINEL = 0x7F00 //**< Signals the end of an event poll cycle */

    //** Events EVENT_USER through EVENT_LAST are for your use
    //   and should be allocated with RegisterEvents()
    ///
    EVENT_USER    = 0x8000

    //**
    //*  This last event is only for bounding internal arrays
    //
    EVENT_LAST    = 0xFFFF

    //* This just makes sure the enum is the size of Uint32 */
    EVENT_ENUM_PADDING = 0x7FFFFFFF
} derive(Eq, Show)

pub typealias UInt64 as WindowFlags

pub const WINDOW_FULLSCREEN           : WindowFlags  = 0x0000000000000001    ///**< window is in fullscreen mode */
pub const WINDOW_OPENGL               : WindowFlags  = 0x0000000000000002    ///**< window usable with OpenGL context */
pub const WINDOW_OCCLUDED             : WindowFlags  = 0x0000000000000004    ///**< window is occluded */
pub const WINDOW_HIDDEN               : WindowFlags  = 0x0000000000000008    ///**< window is neither mapped onto the desktop nor shown in the taskbar/dock/window list; SDL_ShowWindow() is required for it to become visible */
pub const WINDOW_BORDERLESS           : WindowFlags  = 0x0000000000000010    ///**< no window decoration */
pub const WINDOW_RESIZABLE            : WindowFlags  = 0x0000000000000020    ///**< window can be resized */
pub const WINDOW_MINIMIZED            : WindowFlags  = 0x0000000000000040    ///**< window is minimized */
pub const WINDOW_MAXIMIZED            : WindowFlags  = 0x0000000000000080    ///**< window is maximized */
pub const WINDOW_MOUSE_GRABBED        : WindowFlags  = 0x0000000000000100    ///**< window has grabbed mouse input */
pub const WINDOW_INPUT_FOCUS          : WindowFlags  = 0x0000000000000200    ///**< window has input focus */
pub const WINDOW_MOUSE_FOCUS          : WindowFlags  = 0x0000000000000400    ///**< window has mouse focus */
pub const WINDOW_EXTERNAL             : WindowFlags  = 0x0000000000000800    ///**< window not created by SDL */
pub const WINDOW_MODAL                : WindowFlags  = 0x0000000000001000    ///**< window is modal */
pub const WINDOW_HIGH_PIXEL_DENSITY   : WindowFlags  = 0x0000000000002000    ///**< window uses high pixel density back buffer if possible */
pub const WINDOW_MOUSE_CAPTURE        : WindowFlags  = 0x0000000000004000    ///**< window has mouse captured (unrelated to MOUSE_GRABBED) */
pub const WINDOW_MOUSE_RELATIVE_MODE  : WindowFlags  = 0x0000000000008000    ///**< window has relative mode enabled */
pub const WINDOW_ALWAYS_ON_TOP        : WindowFlags  = 0x0000000000010000    ///**< window should always be above others */
pub const WINDOW_UTILITY              : WindowFlags  = 0x0000000000020000    ///**< window should be treated as a utility window, not showing in the task bar and window list */
pub const WINDOW_TOOLTIP              : WindowFlags  = 0x0000000000040000    ///**< window should be treated as a tooltip and does not get mouse or keyboard focus, requires a parent window */
pub const WINDOW_POPUP_MENU           : WindowFlags  = 0x0000000000080000    ///**< window should be treated as a popup menu, requires a parent window */
pub const WINDOW_KEYBOARD_GRABBED     : WindowFlags  = 0x0000000000100000    ///**< window has grabbed keyboard input */
pub const WINDOW_VULKAN               : WindowFlags  = 0x0000000010000000    ///**< window usable for Vulkan surface */
pub const WINDOW_METAL                : WindowFlags  = 0x0000000020000000    ///**< window usable for Metal view */
pub const WINDOW_TRANSPARENT          : WindowFlags  = 0x0000000040000000    ///**< window with transparent buffer */
pub const WINDOW_NOT_FOCUSABLE        : WindowFlags  = 0x0000000080000000    ///**< window should not be focusable */

pub const PROP_WINDOW_CREATE_ALWAYS_ON_TOP_BOOLEAN               : Bytes  = b"SDL.window.create.always_on_top"
pub const PROP_WINDOW_CREATE_BORDERLESS_BOOLEAN                  : Bytes  = b"SDL.window.create.borderless"
pub const PROP_WINDOW_CREATE_CONSTRAIN_POPUP_BOOLEAN             : Bytes  = b"SDL.window.create.constrain_popup"
pub const PROP_WINDOW_CREATE_FOCUSABLE_BOOLEAN                   : Bytes  = b"SDL.window.create.focusable"
pub const PROP_WINDOW_CREATE_EXTERNAL_GRAPHICS_CONTEXT_BOOLEAN   : Bytes  = b"SDL.window.create.external_graphics_context"
pub const PROP_WINDOW_CREATE_FLAGS_NUMBER                        : Bytes  = b"SDL.window.create.flags"
pub const PROP_WINDOW_CREATE_FULLSCREEN_BOOLEAN                  : Bytes  = b"SDL.window.create.fullscreen"
pub const PROP_WINDOW_CREATE_HEIGHT_NUMBER                       : Bytes  = b"SDL.window.create.height"
pub const PROP_WINDOW_CREATE_HIDDEN_BOOLEAN                      : Bytes  = b"SDL.window.create.hidden"
pub const PROP_WINDOW_CREATE_HIGH_PIXEL_DENSITY_BOOLEAN          : Bytes  = b"SDL.window.create.high_pixel_density"
pub const PROP_WINDOW_CREATE_MAXIMIZED_BOOLEAN                   : Bytes  = b"SDL.window.create.maximized"
pub const PROP_WINDOW_CREATE_MENU_BOOLEAN                        : Bytes  = b"SDL.window.create.menu"
pub const PROP_WINDOW_CREATE_METAL_BOOLEAN                       : Bytes  = b"SDL.window.create.metal"
pub const PROP_WINDOW_CREATE_MINIMIZED_BOOLEAN                   : Bytes  = b"SDL.window.create.minimized"
pub const PROP_WINDOW_CREATE_MODAL_BOOLEAN                       : Bytes  = b"SDL.window.create.modal"
pub const PROP_WINDOW_CREATE_MOUSE_GRABBED_BOOLEAN               : Bytes  = b"SDL.window.create.mouse_grabbed"
pub const PROP_WINDOW_CREATE_OPENGL_BOOLEAN                      : Bytes  = b"SDL.window.create.opengl"
pub const PROP_WINDOW_CREATE_PARENT_POINTER                      : Bytes  = b"SDL.window.create.parent"
pub const PROP_WINDOW_CREATE_RESIZABLE_BOOLEAN                   : Bytes  = b"SDL.window.create.resizable"
pub const PROP_WINDOW_CREATE_TITLE_STRING                        : Bytes  = b"SDL.window.create.title"
pub const PROP_WINDOW_CREATE_TRANSPARENT_BOOLEAN                 : Bytes  = b"SDL.window.create.transparent"
pub const PROP_WINDOW_CREATE_TOOLTIP_BOOLEAN                     : Bytes  = b"SDL.window.create.tooltip"
pub const PROP_WINDOW_CREATE_UTILITY_BOOLEAN                     : Bytes  = b"SDL.window.create.utility"
pub const PROP_WINDOW_CREATE_VULKAN_BOOLEAN                      : Bytes  = b"SDL.window.create.vulkan"
pub const PROP_WINDOW_CREATE_WIDTH_NUMBER                        : Bytes  = b"SDL.window.create.width"
pub const PROP_WINDOW_CREATE_X_NUMBER                            : Bytes  = b"SDL.window.create.x"
pub const PROP_WINDOW_CREATE_Y_NUMBER                            : Bytes  = b"SDL.window.create.y"
pub const PROP_WINDOW_CREATE_COCOA_WINDOW_POINTER                : Bytes  = b"SDL.window.create.cocoa.window"
pub const PROP_WINDOW_CREATE_COCOA_VIEW_POINTER                  : Bytes  = b"SDL.window.create.cocoa.view"
pub const PROP_WINDOW_CREATE_WAYLAND_SURFACE_ROLE_CUSTOM_BOOLEAN : Bytes  = b"SDL.window.create.wayland.surface_role_custom"
pub const PROP_WINDOW_CREATE_WAYLAND_CREATE_EGL_WINDOW_BOOLEAN   : Bytes  = b"SDL.window.create.wayland.create_egl_window"
pub const PROP_WINDOW_CREATE_WAYLAND_WL_SURFACE_POINTER          : Bytes  = b"SDL.window.create.wayland.wl_surface"
pub const PROP_WINDOW_CREATE_WIN32_HWND_POINTER                  : Bytes  = b"SDL.window.create.win32.hwnd"
pub const PROP_WINDOW_CREATE_WIN32_PIXEL_FORMAT_HWND_POINTER     : Bytes  = b"SDL.window.create.win32.pixel_format_hwnd"
pub const PROP_WINDOW_CREATE_X11_WINDOW_NUMBER                   : Bytes  = b"SDL.window.create.x11.window"
pub const PROP_WINDOW_CREATE_EMSCRIPTEN_CANVAS_ID_STRING         : Bytes  = b"SDL.window.create.emscripten.canvas_id"
pub const PROP_WINDOW_CREATE_EMSCRIPTEN_KEYBOARD_ELEMENT_STRING  : Bytes  = b"SDL.window.create.emscripten.keyboard_element"

#external
pub type Surface

pub extern "C" fn init_subsystem(flags : InitFlags) -> Bool = "SDL_InitSubSystem"

#borrow(title)
extern "C" fn sdl_create_window_and_renderer(
  title : Bytes,
  width : Int,
  height : Int,
  flags : WindowFlags,
  win : Ref[Window],
  renderer : Ref[Renderer]) -> Bool = "SDL_CreateWindowAndRenderer"

pub fn create_window_and_renderer(
  title : String,
  w : Int,
  h : Int,
  flags : WindowFlags,
  win : Ref[Window],
  renderer : Ref[Renderer]) -> Bool {
  sdl_create_window_and_renderer(@encoding.encode(UTF8, title), w, h, flags, win, renderer)
}

pub extern "C" fn Surface::destroy(self : Surface)  = "SDL_DestroySurface"

pub struct Event {  // 128 bytes struct
  event  : EventType
  _pad1  : Int
  _pad2  : Int64
  _pad3  : Int64
  _pad4  : Int64
  _pad5  : Int64
  _pad6  : Int64
  _pad7  : Int64
  _pad8  : Int64
  _pad9  : Int64
  _pad10 : Int64
  _pad11 : Int64
  _pad12 : Int64
  _pad13 : Int64
  _pad14 : Int64
  _pad15 : Int64
  _pad16 : Int64
}

pub fn[T, U] Event::cast(self : T) -> U = "%identity"

pub typealias UInt as MouseID
pub typealias UInt as WindowID

pub(all) enum MouseButtonFlags {
  BUTTON_LEFT   =   1
  BUTTON_MIDDLE =   2
  BUTTON_RIGHT  =   3
  BUTTON_X1     =   4
  BUTTON_X2     =   5
} derive(Eq, Show)

pub struct MouseDeviceEvent {
  event : EventType
  reserved: UInt
  timestamp : UInt64
  which : MouseID
}

pub struct MouseMotionEvent {
  event : EventType
  reserved: UInt
  timestamp : UInt64
  windowID : WindowID
  which : MouseID
  state : MouseButtonFlags
  x : Float
  y : Float
  xrel : Float
  yrel : Float
}

pub struct WindowEvent {
  event : EventType
  reserved: UInt
  timestamp : UInt64
  windowID : WindowID
  data1 : Int
  data2 : Int
}

pub struct CommonEvent {
  event : EventType
  reserved: UInt
  timestamp : UInt64
}

pub fn make_event() -> Event {
  Event::{
    event: EVENT_FIRST,
    _pad1: 0, _pad2: 0, _pad3: 0, _pad4: 0, _pad5: 0, _pad6: 0, _pad7: 0, _pad8: 0,
    _pad9: 0, _pad10: 0, _pad11: 0, _pad12: 0, _pad13: 0, _pad14: 0, _pad15: 0, _pad16: 0
  }
}

#borrow(event)
pub extern "C" fn poll_event(event : Event) -> Bool = "SDL_PollEvent"
#borrow(event)
pub extern "C" fn wait_event(event : Event) -> Bool = "SDL_WaitEvent"
#borrow(event)
pub extern "C" fn wait_event_timeout(event : Event, ms : Int) -> Bool = "SDL_WaitEventTimeout"

pub extern "C" fn delay(ms : UInt) = "SDL_Delay"

pub extern "C" fn quit() = "SDL_Quit"

pub struct FRect {
  x : Float
  y : Float
  w : Float
  h : Float
}
pub impl Null for FRect

pub struct Rect {
  x : Int
  y : Int
  w : Int
  h : Int
}
pub impl Null for Rect

pub const ALPHA_OPAQUE = 255

pub typealias Int as Color

pub extern "C" fn make_color(r : Byte, g : Byte, b : Byte, alpha : Byte) -> Color = "sdl_make_color"