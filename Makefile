CXX := g++
CXXFLAGS := -std=c++17 -O3 -pthread -Wall -Wextra -pedantic
TARGET := collatz_parallel
SRC := src/main.cpp

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)

run: $(TARGET)
	./$(TARGET) 10000000 8 4096 results/collatz_parallel_results.csv

clean:
	rm -f $(TARGET)
