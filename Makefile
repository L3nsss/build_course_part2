CXX      := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -O2 -Iinclude
AR       := ar
ARFLAGS  := rcs

BUILD    := build
LIB      := $(BUILD)/libcalc.a
APP      := $(BUILD)/app

LIB_OBJ  := $(BUILD)/calc.o
APP_OBJ  := $(BUILD)/main.o

.PHONY: all clean

all: $(APP)

$(BUILD):
	mkdir -p $(BUILD)

$(LIB_OBJ): src/calc.cpp | $(BUILD)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(APP_OBJ): src/main.cpp | $(BUILD)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(LIB): $(LIB_OBJ)
	$(AR) $(ARFLAGS) $@ $^

$(APP): $(APP_OBJ) $(LIB)
	$(CXX) $(CXXFLAGS) $^ -o $@

clean:
	rm -rf $(BUILD)
