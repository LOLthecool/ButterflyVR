extends HBoxContainer
class_name SettingsUI

enum ValueType{
	Bool,
	Num,
	NumRange,
	Enum,
}

signal value_changed(value:Variant)

@export var setting:Setting
@export var description_container:Control
@export var setting_name:Label

var description:Control

func _ready() -> void:
	mouse_entered.connect(on_hover)
	setting.activate(self)

func set_description(description:Control) -> void:
	self.description = description

func set_setting_name(new_name:String) -> void:
	setting_name.text = new_name

func set_value_type(value_type:ValueType, values:Array[Variant], starting_value:Variant) -> void:
	match value_type:
		ValueType.Bool:
			var checkbox:CheckButton = CheckButton.new()
			@warning_ignore("unsafe_cast")
			checkbox.set_pressed_no_signal(starting_value as bool)
			checkbox.toggled.connect(value_changed.emit)
			add_child(checkbox)
		ValueType.Num:
			var box:SpinBox = SpinBox.new()
			box.min_value = values[0]
			box.max_value = values[1]
			box.step = values[2]
			@warning_ignore("unsafe_cast")
			box.set_value_no_signal(starting_value as float)
			box.value_changed.connect(value_changed.emit)
			add_child(box)
		ValueType.NumRange:
			var box:HSlider = HSlider.new()
			box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			box.size_flags_vertical = Control.SIZE_FILL
			box.min_value = values[0]
			box.max_value = values[1]
			box.step = values[2]
			@warning_ignore("unsafe_cast")
			box.set_value_no_signal(starting_value as float)
			box.value_changed.connect(value_changed.emit)
			add_child(box)
		ValueType.Enum:
			var options:OptionButton = OptionButton.new()
			for item:String in values:
				options.get_popup().add_item(item)
			@warning_ignore("unsafe_cast")
			options.select(starting_value as int)
			options.item_selected.connect(value_changed.emit)
			add_child(options)

func on_hover() -> void:
	description_container.modulate = Color.WHITE
	for child:Node in description_container.get_children():
		description_container.remove_child(child)
	description_container.add_child(description)
