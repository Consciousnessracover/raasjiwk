@tool
extends EditorExportPlugin
func _get_name() -> String:return "RuntimeLocalization97"
func _export_begin(_features: PackedStringArray, _is_debug: bool, _path: String, _flags: int) -> void:
    for path in ["res://localization/strings.csv","res://localization/display_aliases_97.json"]:
        add_file(path,FileAccess.get_file_as_bytes(path),false)
