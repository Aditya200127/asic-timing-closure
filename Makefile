all: synth sta

synth:
	mkdir -p build/reports
	yosys -s synth.ys | tee build/reports/yosys.log

sta: synth
	sta -exit -no_splash sta.tcl | tee build/reports/sta.log

clean:
	rm -rf build
