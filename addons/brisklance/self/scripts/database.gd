extends RefCounted
class_name Database_LocalDB_BRK

var database := {}

func get_password() -> String:
	return "password123"

func get_directory_path() -> String:
	return "user://database"

func get_file_name() -> String:
	return "database.dat"

func compute_file_path() -> String:
	var directory_path := get_directory_path()
	if not DirAccess.dir_exists_absolute(directory_path):
		var status := DirAccess.make_dir_recursive_absolute(directory_path)
		if status != OK:
			push_error("Unable to create directory '{0}' (Error: {1}).".format([directory_path, error_string(status)]))
			return ""
	var file_path := "{directory_path}/{file_name}".format({
		"directory_path": get_directory_path(),
		"file_name": get_file_name()
	})
	return file_path

func load_database() -> void:
	var file_path := compute_file_path()
	if file_path.is_empty(): return
	if not FileAccess.file_exists(file_path): return
	var file := FileAccess.open_encrypted_with_pass(file_path, FileAccess.READ, get_password())
	var parsed_content := str_to_var(file.get_as_text())
	if typeof(parsed_content) != TYPE_DICTIONARY: return
	database = parsed_content

func save_database() -> void:
	var file_path := compute_file_path()
	if file_path.is_empty(): return
	var file := FileAccess.open_encrypted_with_pass(file_path, FileAccess.WRITE, get_password())
	file.store_string(var_to_str(database))
	file.flush()
