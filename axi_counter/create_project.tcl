# Create an isolated Vivado project for the AXI4-Lite counter IP.
# Run from the repository root with: vivado -mode batch -source axi_counter/create_project.tcl
set origin_dir [file dirname [file normalize [info script]]]
set project_dir [file join $origin_dir vivado_counter_axi]

create_project contador_axi $project_dir -part xc7z010clg400-1 -force
set_property target_language VHDL [current_project]
set_property default_lib work [current_project]
add_files [file join $origin_dir rtl counter_axi_lite.vhd]
set_property top counter_axi_lite [current_fileset]
update_compile_order -fileset sources_1
puts "Proyecto AXI creado en: $project_dir"
