var is_authorization_supported setget , _is_authorization_supported_getter
var is_edit_profile_supported setget , _is_edit_profile_supported_getter
var is_authorized setget , _is_authorized_getter
var is_guest setget , _is_guest_getter
var id setget , _id_getter
var name setget , _name_getter
var photos setget , _photos_getter
var extra setget , _extra_getter


func _is_authorization_supported_getter():
	return _js_player.isAuthorizationSupported

func _is_edit_profile_supported_getter():
	return _js_player.isEditProfileSupported

func _is_authorized_getter():
	return _js_player.isAuthorized

func _is_guest_getter():
	return _js_player.isGuest

func _id_getter():
	return _js_player.id

func _name_getter():
	return _js_player.name

func _photos_getter():
	var array = []
	for i in range(_js_player.photos.length):
		array.append(_js_player.photos[i])
	return array

func _extra_getter():
	return _utils.convert_to_gd_object(_js_player.extra)

var _js_player = null
var _js_authorize_then = JavaScript.create_callback(self, "_on_js_authorize_then")
var _js_authorize_catch = JavaScript.create_callback(self, "_on_js_authorize_catch")
var _authorize_callback = null
var _js_edit_profile_then = JavaScript.create_callback(self, "_on_js_edit_profile_then")
var _js_edit_profile_catch = JavaScript.create_callback(self, "_on_js_edit_profile_catch")
var _edit_profile_callback = null
var _utils = load("res://addons/playgama_bridge/utils.gd").new()


func authorize(options = null, callback = null):
	if _authorize_callback != null:
		return
	
	_authorize_callback = callback
	
	var js_options = null
	if options:
		js_options = _utils.convert_to_js(options)
	
	_js_player.authorize(js_options) \
		.then(_js_authorize_then) \
		.catch(_js_authorize_catch)

# On success player name and photos already hold the new values.
func edit_profile(callback = null):
	if _edit_profile_callback != null:
		return
	
	_edit_profile_callback = callback
	
	_js_player.editProfile() \
		.then(_js_edit_profile_then) \
		.catch(_js_edit_profile_catch)


func _init(js_player):
	_js_player = js_player

func _on_js_authorize_then(args):
	if _authorize_callback != null:
		_authorize_callback.call_func(true)
		_authorize_callback = null

func _on_js_authorize_catch(args):
	if _authorize_callback != null:
		_authorize_callback.call_func(false)
		_authorize_callback = null

func _on_js_edit_profile_then(args):
	if _edit_profile_callback != null:
		_edit_profile_callback.call_func(true)
		_edit_profile_callback = null

func _on_js_edit_profile_catch(args):
	if _edit_profile_callback != null:
		_edit_profile_callback.call_func(false)
		_edit_profile_callback = null
