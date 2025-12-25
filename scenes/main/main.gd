extends Node

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		print("Foo: {0}".format([SampleDatabase_LocalDB_BRK.get_singleton().foo]))
		SampleDatabase_LocalDB_BRK.get_singleton().foo += 1
		SampleDatabase_LocalDB_BRK.get_singleton().save_database()
