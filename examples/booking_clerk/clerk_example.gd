# the underlying system corresponds the the example used 
# by M. Pidd, Computer Simulation in Management Science, 5th ed., Wiley, 2004
extends Node

func _ready() -> void:
	# the control 
	var sim = SimulationManager.new()
	add_child(sim)

	# two queues and two clerks
	var c_queue = SimulationQueue.new()
	var p_queue = SimulationQueue.new()
	var clerk = SimulationResource.new()
	clerk.capacity = 2
	
	# arrival and service time distributions for phone and personal
	var phone_arrival = TimeDistribution.Constant.new(10)
	var phone_service = TimeDistribution.Constant.new(15)
	var personal_arrival = TimeDistribution.Constant.new(12)
	var personal_service = TimeDistribution.Constant.new(15)

	# create the specific c conditions
	var c_personal = ClerkTaskCondition.new(sim, clerk, p_queue, 2, "Personal", personal_service, personal_arrival)
	var c_phone = ClerkTaskCondition.new(sim, clerk, c_queue, 1, "Phone", phone_service, phone_arrival)
	
	sim.add_c_condition(c_personal)
	sim.add_c_condition(c_phone)	

	# start the arrival streams
	sim.schedule_event(personal_arrival.get_interval(), c_personal.schedule_arrival)
	sim.schedule_event(phone_arrival.get_interval(), c_phone.schedule_arrival)
	
	# run
	sim.run_duration = 100
	var finished = sim.simulation_finished
	sim.simulate()
	await finished
	
	# and print stats
	c_personal.print_stats()
	c_phone.print_stats()

	if DisplayServer.get_name() == "headless":
		for child in get_children():
			child.queue_free()
		get_tree().quit()
	else:
		print("Simulation finished (headless/console-only model). Output is written to the Godot Output panel above.")
		_show_completion_overlay(c_personal, c_phone)

func _show_completion_overlay(c_personal: ClerkTaskCondition, c_phone: ClerkTaskCondition) -> void:
	var layer := CanvasLayer.new()
	add_child(layer)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(center)

	var panel := PanelContainer.new()
	center.add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 32)
	margin.add_theme_constant_override("margin_right", 32)
	margin.add_theme_constant_override("margin_top", 24)
	margin.add_theme_constant_override("margin_bottom", 24)
	panel.add_child(margin)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 18)
	margin.add_child(vbox)

	var label := Label.new()
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 24)
	label.text = (
		"Booking Clerk Simulation Finished (console-only example)\n\n"
		+ "Personal | Queue length: %d, Arrivals: %d, Departures: %d\n" % [c_personal.queue.get_count(), c_personal.arrivals, c_personal.departures]
		+ "Phone    | Queue length: %d, Arrivals: %d, Departures: %d\n\n" % [c_phone.queue.get_count(), c_phone.arrivals, c_phone.departures]
		+ "Detailed event trace and results are also printed in the Godot Output panel."
	)
	vbox.add_child(label)

	var close_button := Button.new()
	close_button.text = "Close Window"
	close_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	close_button.add_theme_font_size_override("font_size", 22)
	close_button.pressed.connect(func() -> void:
		for child in get_children():
			child.queue_free()
		get_tree().quit()
	)
	vbox.add_child(close_button)
