extends CanvasLayer
class_name DebugConsole

var expression = Expression.new()
@onready var input : LineEdit = $Container/VBoxContainer/LineEdit
@onready var out : RichTextLabel = $Container/VBoxContainer/RichTextLabel

func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"debug"):
		if visible:
			hide()
		else:
			show()

class CustomLogger extends Logger:
	var log_message : Callable
	var log_error : Callable
	
	func _log_message(message: String, error: bool) -> void:
		if error:
			log_error.call(message)
		else:
			log_message.call(message)

	func _log_error(
			_function: String,
			_file: String,
			_line: int,
			_code: String,
			rationale: String,
			_editor_notify: bool,
			_error_type: int,
			_script_backtraces: Array[ScriptBacktrace]
	) -> void:
		log_error.call(rationale)

func _init() -> void:
	visible = false
	var logger = CustomLogger.new()
	logger.log_message = func(message: String) -> void: out.text += message
	logger.log_error = func(message: String) -> void: out.text += "[color=red]" + message + "[/color]"
	OS.add_logger(logger)

func _ready() -> void:
	input.text_submitted.connect(parse_command)
	
func parse_command(command) -> void:
	var error = expression.parse(command)
	if error != OK:
		out.text += "[color=red]" + expression.get_error_text() + "[/color]\n"
		return
	var result = expression.execute([], self)
	if !expression.has_execute_failed():
		out.text += "[color=gray]>"+input.text+"[/color]\n"
		input.clear()
		if result:
			out.text += ">" + str(result) + "\n"
	else:
		out.text += "[color=red]" + expression.get_error_text() + "[/color]\n"
		return
