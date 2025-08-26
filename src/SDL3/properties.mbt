pub typealias UInt as PropertiesID

pub extern "C" fn create_property() -> PropertiesID = "SDL_CreateProperties"
#borrow(name)
pub extern "C" fn set_pointer_property(
  props : PropertiesID, name : Bytes, value : Pointer) -> Bool = "SDL_SetPointerProperty"
#borrow(name)
pub extern "C" fn set_bool_property(
  props : PropertiesID, name : Bytes, value : Bool) -> Bool = "SDL_SetBooleanProperty"
#borrow(name)
pub extern "C" fn set_number_property(
  props : PropertiesID, name : Bytes, value : Int64) -> Bool = "SDL_SetNumberProperty"