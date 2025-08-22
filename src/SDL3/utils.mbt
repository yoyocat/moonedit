///|
#external
pub type Nullable[_]

///|
extern "c" fn Nullable::_none() -> Nullable[Unit] = "sdl_null_ptr"

///|
extern "c" fn Nullable::_is_null(self : Nullable[Unit]) -> Bool = "sdl_is_null_ptr"

///|
pub fn[T] Nullable::some(value : T) -> Nullable[T] = "%identity"

///|
pub fn[T] Nullable::unwrap(self : Nullable[T]) -> T = "%identity"

///|
pub fn[T, U] Nullable::cast(self : Nullable[T]) -> Nullable[U] = "%identity"

///|
pub fn[T] Nullable::none() -> Nullable[T] {
  Nullable::_none().cast()
}

///|
pub fn[T] none() -> Nullable[T] {
  Nullable::_none().cast()
}

///|
pub fn[T] Nullable::is_null(self : Nullable[T]) -> Bool {
  self.cast()._is_null()
}

///|
pub fn[T] Nullable::make(obj : T?) -> Nullable[T] {
  match obj {
    Some(value) => Nullable::some(value)
    None => Nullable::none()
  }
}

///|
pub fn[T] Nullable::value(self : Nullable[T]) -> T? {
  if self.is_null() {
    return None
  } else {
    return Some(self.unwrap())
  }
}

pub(open) trait Null {
  null() -> Self = _
}

impl Null with null() {
  Nullable::_none().cast().unwrap()
}