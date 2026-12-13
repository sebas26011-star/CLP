onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+system_bd -L xilinx_vip -L axi_infrastructure_v1_1_0 -L axi_vip_v1_1_4 -L processing_system7_vip_v1_0_6 -L work -L generic_baseblocks_v2_1_0 -L fifo_generator_v13_2_3 -L axi_data_fifo_v2_1_17 -L axi_register_slice_v2_1_18 -L axi_protocol_converter_v2_1_18 -L lib_cdc_v1_0_2 -L proc_sys_reset_v5_0_13 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 work.system_bd work.glbl

do {wave.do}

view wave
view structure

do {system_bd.udo}

run -all

endsim

quit -force
