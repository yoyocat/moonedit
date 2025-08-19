fn main {
  if !@SDL.init_subsystem(@SDL.INIT_VIDEO) {
    abort("SDL init failed")
  }
  let win = @SDL.create_window("Hello SDL", 600, 800, @SDL.WINDOW_RESIZABLE)
  let e = @SDL.make_event()
  let mut done = false
  while !done {
    if @SDL.wait_event(e) {
      match e.event {
        @SDL.EVENT_QUIT => done = true
        @SDL.EVENT_MOUSE_MOTION => {
          let mouse_event = @SDL.as_mouse_motion_event(e)
          println(mouse_event.x)
        }
        _ => println(e.event)
      }
    }
  }
  @SDL.destroy_window(win)
  @SDL.quit()
}
