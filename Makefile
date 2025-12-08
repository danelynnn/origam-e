# https://stackoverflow.com/a/30602701/6794873
SRC_DIR := src
BIN_DIR := bin

EXE := $(BIN_DIR)/hellomake

SRC := $(wildcard $(SRC_DIR)/*.cpp)
OBJ := $(SRC:$(SRC_DIR)/%.cpp=$(BIN_DIR)/%.o)

CXXFLAGS := -Iinclude -MMD -MP # -I is a preprocessor flag, not a compiler flag
CXX      := -Wall # some warnings about bad code
LDFLAGS  := -Llib # -L is a linker flag
LDLIBS   := -lm # Left empty if no libs are needed

run:
	./$(EXE)
all: $(EXE)

.PHONY: run all clean

$(EXE): $(OBJ) | $(BIN_DIR)
	g++ $(LDFLAGS) $^ $(LDLIBS) -o $@

$(BIN_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BIN_DIR)
	g++ $(CXXFLAGS) $(CXX) -c $< -o $@

$(BIN_DIR):
	mkdir -p $@

clean:
	@$(RM) -rv $(BIN_DIR) $(OBJ_DIR)

-include $(OBJ:.o=.d)
