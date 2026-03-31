public namespace cJSON {

public struct cJSON {
    public var next : *mut cJSON
    public var prev : *mut cJSON
    public var child : *mut cJSON
    public var type : int
    public var valuestring : *mut char
    public var valueint : int
    public var valuedouble : double
    public var string : *mut char
}

public struct ffi {
    @extern
    func cJSON_Version() : *char;

    @extern
    func cJSON_Parse(value : *char) : *mut cJSON;

    @extern
    func cJSON_Delete(item : *mut cJSON) : void;

    @extern
    func cJSON_Print(item : *mut cJSON) : *mut char;

    @extern
    func cJSON_PrintUnformatted(item : *mut cJSON) : *mut char;

    @extern
    func cJSON_GetArraySize(array : *mut cJSON) : int;

    @extern
    func cJSON_GetArrayItem(array : *mut cJSON, index : int) : *mut cJSON;

    @extern
    func cJSON_GetObjectItem(object : *mut cJSON, string : *char) : *mut cJSON;

    @extern
    func cJSON_IsString(item : *mut cJSON) : int;

    @extern
    func cJSON_IsNumber(item : *mut cJSON) : int;

    @extern
    func cJSON_IsBool(item : *mut cJSON) : int;

    @extern
    func cJSON_IsNull(item : *mut cJSON) : int;

    @extern
    func cJSON_IsArray(item : *mut cJSON) : int;

    @extern
    func cJSON_IsObject(item : *mut cJSON) : int;

    @extern
    func cJSON_GetNumberValue(item : *mut cJSON) : double;

    @extern
    func cJSON_GetStringValue(item : *mut cJSON) : *char;

    @extern
    func cJSON_CreateObject() : *mut cJSON;

    @extern
    func cJSON_CreateArray() : *mut cJSON;

    @extern
    func cJSON_CreateString(string : *char) : *mut cJSON;

    @extern
    func cJSON_CreateNumber(num : double) : *mut cJSON;

    @extern
    func cJSON_AddItemToObject(object : *mut cJSON, string : *char, item : *mut cJSON) : void;

    @extern
    func cJSON_AddItemToArray(array : *mut cJSON, item : *mut cJSON) : void;
    
    @extern
    func cJSON_free(ptr : *void) : void;
}

}
