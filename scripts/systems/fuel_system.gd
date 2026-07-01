class_name FuelSystem
extends Node

@export var fuel: FuelComponent
@export var stats: PlayerStats

func _ready() -> void:
	fuel.current = stats.fuel_max
	fuel.max = stats.fuel_max
	fuel.fuel_changed.emit(fuel.current, fuel.max)

func _process(delta: float) -> void:
	if stats.fuel_drain_per_second > 0.0 and fuel.current > 0.0:
		consume(stats.fuel_drain_per_second * delta)

## Returns true if the amount was available and consumed.
func consume(amount: float) -> bool:
	if fuel.current <= 0.0:
		return false
	fuel.current = max(fuel.current - amount, 0.0)
	fuel.fuel_changed.emit(fuel.current, fuel.max)
	if fuel.current <= 0.0:
		fuel.fuel_depleted.emit()
	return true
