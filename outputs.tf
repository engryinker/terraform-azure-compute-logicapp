output "logic_apps" {
  description = "Map (same keys as var.logic_apps) of every output from each Logic App workflows created -- see upstream module docs for the full shape."
  value       = module.logic_app
}
