class_name FuelComponent
extends Node

signal fuel_changed(current: float, max: float)
signal fuel_depleted

var current: float = 0.0
var max: float = 0.0
