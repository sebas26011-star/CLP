# Ejecutar desde Vivado:
#   vivado -mode batch -source create_project.tcl

set project_name contador_uart_arty_z7_10
set origin_dir [file dirname [file normalize [info script]]]
set project_dir [file join $origin_dir vivado_project]

create_project $project_name $project_dir -part xc7z010clg400-1 -force
set_property target_language VHDL [current_project]
set_property default_lib work [current_project]

add_files [list \
  [file join $origin_dir src uart_rx.vhd] \
  [file join $origin_dir src uart_tx.vhd] \
  [file join $origin_dir src counter_uart_top.vhd]]
add_files -fileset constrs_1 [file join $origin_dir constraints arty_z7_10.xdc]
add_files -fileset sim_1 [file join $origin_dir src tb_counter_uart_top.vhd]

set_property top counter_uart_top [current_fileset]
set_property top tb_counter_uart_top [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
save_project_as $project_name $project_dir
puts "Proyecto creado en: $project_dir"
