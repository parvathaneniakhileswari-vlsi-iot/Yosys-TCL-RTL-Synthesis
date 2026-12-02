
# Day 2 - Automated RTL Synthesis using Yosys and Tcl

# Project directory
set project_dir [file normalize [file join [file dirname [info script]] ..]]

# Input RTL file
set rtl_file [file normalize [file join $project_dir .. Day1_Verilog rtl alu.v]]

# Top module
set top_module "alu"

# Output directories
set scripts_dir [file join $project_dir scripts]
set reports_dir [file join $project_dir reports]
set netlist_dir [file join $project_dir netlist]
set logs_dir [file join $project_dir logs]

# Create directories if missing
foreach dir [list $scripts_dir $reports_dir $netlist_dir $logs_dir] {
    file mkdir $dir
}

# Check RTL file
if {![file exists $rtl_file]} {
    puts "ERROR: RTL file not found: $rtl_file"
    exit 1
}

# Generate Yosys script
set ys_file [file join $scripts_dir alu_auto.ys]

set fp [open $ys_file w]
puts $fp "read_verilog \"$rtl_file\""
puts $fp "hierarchy -top $top_module"
puts $fp "proc"
puts $fp "opt"
puts $fp "check"
puts $fp "synth -top $top_module"
puts $fp "tee -o reports/alu_statistics.txt stat"
puts $fp "write_verilog \"$netlist_dir/alu_synth.v\""
close $fp

# Run Yosys and save log
set log_file [file join $logs_dir alu_synthesis.log]

puts "Starting automated Yosys synthesis..."

if {[catch {exec yosys -s $ys_file > $log_file 2>@1} result]} {
    puts "SYNTHESIS FAILED"
    puts $result
    exit 1
} else {
    puts "SYNTHESIS COMPLETED SUCCESSFULLY"
}

# Save status report
set status_file [file join $reports_dir alu_status.txt]
set fp [open $status_file w]
puts $fp "Project: Automated RTL Synthesis using Yosys and Tcl"
puts $fp "Top module: $top_module"
puts $fp "RTL input: $rtl_file"
puts $fp "Synthesis status: SUCCESS"
close $fp

puts "Netlist: $netlist_dir/alu_synth.v"
puts "Statistics: $reports_dir/alu_statistics.txt"
puts "Log: $log_file"
