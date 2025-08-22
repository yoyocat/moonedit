fn main {
  if !@SDL.init_subsystem(@SDL.INIT_VIDEO) {
    println("SDL init failed")
  }
  if !@SDL.ttf_init() {
    println("Cannot init SDL_ttf")
  }
  let win = @SDL.create_window("Hello SDL", 600, 800, @SDL.WINDOW_RESIZABLE)
  let renderer = @SDL.create_renderer(win, "")

  guard @SDL.open_font("C:\\Windows\\Fonts\\consola.ttf", 26.0).value() is Some(font) else {
    println("cannot open font")
  }
  guard @SDL.open_font("C:\\Windows\\Fonts\\msyh.ttc", 26.0).value() is Some(font2) else {
    println("cannot open font2")
  }

  font.add_fallback(font2) |> ignore

  let fg = @SDL.make_color(0, 0, 0, 255)
  let bg = @SDL.make_color(244, 244, 244, 255)
  let surf = @SDL.render_text_lcd(font, "Hello 你好!", 0, fg, bg)
  guard renderer.create_texture_from_surface(surf).value() is Some(texture) else {
    println("Cannot create texture")
  }

  let w : Ref[Float] = {val: 0}
  let h : Ref[Float] = {val: 0}
  texture.get_size(w, h) |> ignore

  let e = @SDL.make_event()
  let mut done = false
  while !done {
    if @SDL.wait_event_timeout(e, 17) {
      match e.event {
        @SDL.EVENT_QUIT => done = true
        @SDL.EVENT_MOUSE_MOTION => {
          let mouse_event : @SDL.MouseMotionEvent = e.cast()
          println(mouse_event.x)
        }
        _ => println(e.event)
      }
    }
    let _ = renderer.set_render_scale(1, 1)
    let dst = @SDL.FRect::{x: 33, y: 33, w: w.val, h: h.val}
    renderer.set_render_draw_color(24, 2, 24, 255) |> ignore
    renderer.render_clear() |> ignore
    renderer.render_texture(texture, @SDL.FRect::null(), dst) |> ignore
    renderer.render_present() |> ignore
  }
  win.destroy()
  @SDL.quit()
}
