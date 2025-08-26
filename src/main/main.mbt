fn main {
  if !@SDL.init_subsystem(@SDL.INIT_VIDEO) {
    println("SDL init failed")
  }
  if !@SDL.ttf_init() {
    println("Cannot init SDL_ttf")
  }
  let win = @SDL.create_window("Hello SDL", 600, 800, @SDL.WINDOW_RESIZABLE)
  let props = @SDL.create_property()
  @SDL.set_pointer_property(props, @SDL.PROP_WINDOW_CREATE_PARENT_POINTER, win.ptr()) |> ignore
  @SDL.set_bool_property(props, @SDL.PROP_WINDOW_CREATE_BORDERLESS_BOOLEAN, true) |> ignore
  @SDL.set_bool_property(props, @SDL.PROP_WINDOW_CREATE_TRANSPARENT_BOOLEAN, true) |> ignore
  @SDL.set_bool_property(props, @SDL.PROP_WINDOW_CREATE_TOOLTIP_BOOLEAN, true) |> ignore
  @SDL.set_number_property(props, @SDL.PROP_WINDOW_CREATE_WIDTH_NUMBER, 23) |> ignore
  @SDL.set_number_property(props, @SDL.PROP_WINDOW_CREATE_HEIGHT_NUMBER, 33) |> ignore
  //let cursor = @SDL.create_window("cursor", 2, 33, @SDL.WINDOW_BORDERLESS | @SDL.WINDOW_TRANSPARENT)
  guard @SDL.create_window_with_properties(props).val() is Some(cursor) else {
    println("cannot create cursor window")
  }
  let renderer = @SDL.create_renderer(win, "")
  let renderer2 = @SDL.create_renderer(cursor, "")
  renderer.set_vsync(1) |> ignore

  guard @SDL.open_font("C:\\Windows\\Fonts\\consola.ttf", 26.0).val() is Some(font) else {
    println("cannot open font")
  }
  guard @SDL.open_font("D:\\msyh.ttf", 26.0).val() is Some(font2) else {
    println("cannot open font2")
  }

  font.add_fallback(font2) |> ignore

  let fg = @SDL.make_color(0, 0, 0, 255)
  let bg = @SDL.make_color(244, 244, 244, 255)
  let surf = @SDL.render_text_lcd(font, "Hello 你好!", 0, fg, bg)
  guard renderer.create_texture_from_surface(surf).val() is Some(texture) else {
    println("Cannot create texture")
  }

  let w : Ref[Float] = {val: 0}
  let h : Ref[Float] = {val: 0}
  texture.get_size(w, h) |> ignore

  //let cursor_rect = @SDL.Rect::{x: 53, y: 33, w: 3, h: h.val.to_int()}
  let _ = renderer.set_render_scale(1, 1)
  let dst = @SDL.FRect::{x: 33, y: 33, w: w.val, h: h.val}
  renderer.set_render_draw_color(24, 2, 24, 255) |> ignore
  renderer.render_clear() |> ignore
  renderer.render_texture(texture, @SDL.FRect::null(), @SDL.Nullable::make(Some(dst))) |> ignore
  renderer.render_present() |> ignore

  renderer2.set_render_draw_color(22, 22, 22, 168) |> ignore
  renderer2.render_clear() |> ignore
  renderer2.render_present() |> ignore

  cursor.set_position(53, 33) |> ignore

  let mut done = false
  let mut blink = true
  let e = @SDL.make_event()
  while !done {
    if @SDL.wait_event_timeout(e, 500) {
      match e.event {
        @SDL.EVENT_QUIT => done = true
        @SDL.EVENT_MOUSE_MOTION => {
          let mouse_event : @SDL.MouseMotionEvent = e.cast()
          println(mouse_event.x)
        }
        _ => println(e.event)
      }
    }

    // renderer.set_clip_rect(cursor_rect) |> ignore

    blink = !blink
    if blink {
      cursor.set_opacity(0) |> ignore
    } else {
      cursor.set_opacity(1) |> ignore
    }

    // renderer.render_line(53, 33, 53, 33 + h.val) |> ignore
    // renderer.render_present() |> ignore
    // renderer.set_clip_rect(@SDL.Rect::null()) |> ignore
  }
  win.destroy()
  @SDL.quit()
}
