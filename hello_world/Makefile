CC = iverilog 
FLAGS = -Wall -g2012
TARGET = hello_world
SOURCES = hello_world.v 
WAVES = waveform.vcd

# Default target
all: compile run

# Step 1: Compile Verilog files
compile:
	$(CC) $(FLAGS) -o $(TARGET) $(SOURCES)

# Step 2: Run simulation to generate VCD
run:
	vvp $(TARGET)

# Step 3: Open waveforms in GTKWave
wave:
	gtkwave $(WAVES)

# Clean up generated files
clean:
	rm -f $(TARGET) $(WAVES)

.PHONY: all compile run wave clean 