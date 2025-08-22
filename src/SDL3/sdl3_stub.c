#include "moonbit.h"
#include <SDL3/SDL.h>
#include <SDL3_ttf/SDL_ttf.h>

void* sdl_null_ptr() {
  return NULL;
}

int sdl_is_null_ptr(void *ptr) {
  return ptr == NULL;
}

SDL_Renderer * _SDL_CreateRenderer(SDL_Window *window, const char *name) {
    if (name[0] == '\0') name = NULL;
    return SDL_CreateRenderer(window, name);
}

SDL_Surface * _TTF_RenderText_LCD(TTF_Font *font, const char *text, unsigned int length, SDL_Color fg, SDL_Color bg) {
    return TTF_RenderText_LCD(font,text,length, fg, bg);
}

SDL_Color sdl_make_color(Uint8 r, Uint8 g, Uint8 b, Uint8 a) {
    SDL_Color color = {r, g, b, a};
    return color;
}