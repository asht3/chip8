CC = g++
CXXFLAGS = -Wall -Wextra -Werror -g -Iinclude
LDFLAGS += -lSDL2

TARGET = chip8
SRCS = src/chip8.cpp src/main.cpp src/cpu.cpp src/display.cpp src/input.cpp src/memory.cpp src/sound.cpp
OBJS = $(patsubst src/%.cpp, obj/%.o, $(SRCS))
TEST_TARGET = obj/chip8_tests
TEST_SRCS = tests/test_chip8.cpp src/cpu.cpp src/display.cpp src/input.cpp src/memory.cpp
TEST_HEADERS = $(wildcard include/*.hpp)

$(TARGET): $(OBJS)
	$(CC) $(CXXFLAGS) -o $(TARGET) $(OBJS) $(LDFLAGS)

obj/%.o: src/%.cpp
	@mkdir -p obj
	$(CC) $(CXXFLAGS) -MMD -MP -c $< -o $@

$(TEST_TARGET): $(TEST_SRCS) $(TEST_HEADERS)
	@mkdir -p obj
	$(CC) $(CXXFLAGS) -o $@ $(TEST_SRCS) $(LDFLAGS)

test: $(TEST_TARGET)
	./$(TEST_TARGET)

clean:
	rm -f $(TARGET) $(TEST_TARGET) obj/*.o obj/*.d

fclean: clean
	rm -f $(TARGET)

re: fclean $(TARGET)

run: $(TARGET)
	./$(TARGET)

.PHONY: clean fclean re run test

-include $(OBJS:.o=.d)
