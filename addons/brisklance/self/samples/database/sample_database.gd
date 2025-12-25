extends Database_LocalDB_BRK
class_name SampleDatabase_LocalDB_BRK

const FOO_KEY := &"foo"

var foo : int :
	set(p_value): database[FOO_KEY] = p_value
	get: return database.get_or_add(FOO_KEY, 0)

static var singleton : SampleDatabase_LocalDB_BRK

func get_file_name() -> String:
	return "sample_database.dat"

static func get_singleton() -> SampleDatabase_LocalDB_BRK:
	if not singleton:
		singleton = SampleDatabase_LocalDB_BRK.new()
		singleton.load_database()
	return singleton
