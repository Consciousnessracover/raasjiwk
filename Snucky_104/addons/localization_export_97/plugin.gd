@tool
extends EditorPlugin
var catalog_export: EditorExportPlugin
func _enter_tree() -> void:
    catalog_export=preload("res://addons/localization_export_97/runtime_catalog_export.gd").new()
    add_export_plugin(catalog_export)
func _exit_tree() -> void:
    if catalog_export!=null:remove_export_plugin(catalog_export)
