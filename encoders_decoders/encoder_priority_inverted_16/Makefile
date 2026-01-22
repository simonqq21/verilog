CC = iverilog 
FLAGS = -Wall -g2012
TARGET = encoder_priority_inverted_16
SOURCES = ${TARGET}.v ${TARGET}_tb.v 
WAVES = waveform.vcd
WAVES_SAVE = waveform.gtkw
VVP_FLAGS = -fst

# Default target
all: compile run

# Step 1: Compile Verilog files
compile:
	$(CC) $(FLAGS) -o $(TARGET) $(SOURCES)

# Step 2: Run simulation to generate VCD
run:
	vvp $(TARGET) $(VVP_FLAGS) 

# Step 3: Open waveforms in GTKWave
wave:
	gtkwave $(WAVES) $(WAVES_SAVE) & 

# Clean up generated files
clean:
	rm -f $(TARGET) $(WAVES)

.PHONY: all compile run wave clean 