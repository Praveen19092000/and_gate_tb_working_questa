##################################################
# User Configuration
##################################################

TEST ?= and_test

PROJECT_DIR := $(shell cygpath -m $(shell cd .. && pwd))

RTL_DIR := $(PROJECT_DIR)/rtl
TB_DIR  := $(PROJECT_DIR)/tb

RUN_DIR  := $(PROJECT_DIR)/runs/$(TEST)_run
DUMP_DIR := $(RUN_DIR)/dumps

VLIB = vlib
VMAP = vmap
VLOG = vlog
VSIM = vsim

TOP = top

##################################################
# Default Target
##################################################

all: run

##################################################
# Setup Directories
##################################################

setup:
	@mkdir -p $(RUN_DIR)
	@mkdir -p $(DUMP_DIR)

##################################################
# Compile
##################################################

compile: setup
	@echo "======================================"
	@echo "Compiling Test : $(TEST)"
	@echo "Run Directory  : $(RUN_DIR)"
	@echo "======================================"

	cd $(RUN_DIR) && \
	$(VLIB) work > compile.log 2>&1 && \
	$(VMAP) work work >> compile.log 2>&1 && \
	$(VLOG) -sv +acc=rnb \
	+incdir+$(TB_DIR) \
	$(RTL_DIR)/and_gate.sv \
	$(TB_DIR)/and_if.sv \
	$(TB_DIR)/and_pkg.sv \
	$(TB_DIR)/top.sv \
	-work work \
	-l compile.log

##################################################
# Batch Simulation
##################################################

run: compile
	@echo "======================================"
	@echo "Running Test : $(TEST)"
	@echo "======================================"

	cd $(RUN_DIR) && \
	$(VSIM) \
	-debugDB \
	-voptargs=+acc \
	work.$(TOP) \
	-do "log -r sim:/*; run -all; quit -f" \
	-wlf dumps/$(TEST).wlf \
	-l sim.log

##################################################
# GUI Simulation
##################################################

gui: compile
	@echo "======================================"
	@echo "Launching Questa GUI"
	@echo "======================================"

	cd $(RUN_DIR) && \
	$(VSIM) \
	-debugDB \
	-voptargs=+acc \
	work.$(TOP) \
	-wlf dumps/$(TEST).wlf

##################################################
# View Existing Waveform
##################################################

view:
	@echo "======================================"
	@echo "Opening Existing Waveform"
	@echo "======================================"

	cd $(RUN_DIR) && \
	$(VSIM) -view dumps/$(TEST).wlf

##################################################
# Clean Current Test
##################################################

clean:
	rm -rf $(RUN_DIR)

##################################################
# Clean All Runs
##################################################

clean_all:
	rm -rf $(PROJECT_DIR)/runs

##################################################
# Help
##################################################

help:
	@echo "make compile"
	@echo "make run"
	@echo "make gui"
	@echo "make view"
	@echo "make clean"
	@echo "make clean_all"
