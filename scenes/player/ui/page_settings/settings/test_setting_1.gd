extends Setting

func get_value_type() -> SettingsUI.ValueType:
	return SettingsUI.ValueType.Bool

func get_values() -> Array[Variant]:
	return []

func get_default_value() -> Variant:
	return true

func modify_description_scene(root:Control) -> void:
	(root as Label).text = "toogles the toogle to toggle things togglly"

func get_setting_name() -> String:
	return "toggle"

func on_value_changed(value:Variant) -> void:
	@warning_ignore("unsafe_cast")
	print(value as bool)
