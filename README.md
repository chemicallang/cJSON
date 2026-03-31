# cJSON for Chemical

cJSON bindings for Chemical.

## Usage

```chmod
import "chemicallang/cJSON"
```

### Example

```chemical
func main() : int {
    var root = cJSON::ffi::cJSON_CreateObject()
    cJSON::ffi::cJSON_AddItemToObject(root, "name", cJSON::ffi::cJSON_CreateString("Chemical"))
    
    var out = cJSON::ffi::cJSON_Print(root)
    std::print(out)
    
    cJSON::ffi::cJSON_Delete(root)
    cJSON::ffi::cJSON_free(out as *void)
    return 0
}
```
