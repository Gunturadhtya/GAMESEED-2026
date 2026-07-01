class_name Player
extends RigidBody2D

@export var stats: PlayerStats

# components - data
@onready var fuel: FuelComponent = $Components/FuelComponent
@onready var thrust: ThrustComponent = $Components/ThrustComponent
@onready var aim: AimComponent = $Components/AimComponent
@onready var grounded: GroundedComponent = $Components/GroundedComponent
@onready var score: ScoreComponent = $Components/ScoreComponent

# systems - behavior
@onready var fuel_system: FuelSystem = $Systems/FuelSystem
@onready var thrust_system: ThrustSystem = $Systems/ThrustSystem
@onready var aim_system: AimSystem = $Systems/AimSystem
@onready var ground_detection_system: GroundDetectionSystem = $Systems/GroundDetectionSystem
@onready var score_system: ScoreSystem = $Systems/ScoreSystem

@onready var state_machine: _StateMachine = $PlayerStateMachine

func _ready() -> void:
	mass = stats.mass_override
	linear_damp = stats.linear_damp
	angular_damp = stats.angular_damp
