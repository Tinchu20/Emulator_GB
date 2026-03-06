#WORKSPACE = $(strip ..)

#WORKSPACE = $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/..)
WORKSPACE = $(abspath $(CURDIR)/..)

DIR_CODE  = $(WORKSPACE)/code
DIR_BIN   = $(WORKSPACE)/bin
DIR_OBJ   = $(WORKSPACE)/obj

C_SRC        = $(shell find $(DIR_CODE) -iname "*.c")
DIR_C_SRC    = $(patsubst %/, %, $(sort $(dir $(C_SRC))))

C_HEADER     = $(shell find $(DIR_CODE) -iname "*.h")
DIR_C_HEADER = $(patsubst %/, %, $(sort $(dir $(C_HEADER))))

C_OBJ        = $(patsubst $(DIR_CODE)/%.c, $(DIR_OBJ)/%.o, $(C_SRC))

#C_DEPS       = $(shell find $(DIR_OBJ) -iname "*.d" 2>/dev/null)
C_DEPS       = $(C_OBJ:.o=.d)

DIR_C_HEADER_INCLUDE = $(addprefix -I, $(DIR_C_HEADER))

TARGET = $(DIR_BIN)/emulator_gb

SDL2_CFLAGS = $(shell sdl2-config --cflags)
SDL2_LIBS   = $(shell sdl2-config --libs)

GCC           = gcc
DEP           = -MMD -MP -MF $(@:.o=.d)
CFLAGS        = -Wall -Werror
MKDIR         = mkdir -p
RM            = rm -rf

.PHONY : all clean run

all : $(TARGET)

$(TARGET) : $(C_OBJ)
	@if [ ! -d $(dir $@) ]; then				\
		echo;									\
		echo "Creating Director : $(dir $@)";	\
		echo;									\
		$(MKDIR) $(dir $@);						\
	fi

	$(GCC) $^ $(SDL2_LIBS) -o $@
#$(GCC) $^ -lSDL2 -o $@

$(DIR_OBJ)/%.o : $(DIR_CODE)/%.c
	@if [ ! -d $(dir $@) ]; then				\
		echo;									\
		echo "Creating Director : $(dir $@)";	\
		echo;									\
		$(MKDIR) $(dir $@);						\
	fi

	$(GCC) $(CFLAGS) $(SDL2_CFLAGS) $(DIR_C_HEADER_INCLUDE) $(DEP) -c $< -o $@

clean :
	$(RM) $(DIR_OBJ) $(DIR_BIN)


temp:
	@echo $(C_SRC)
	@echo $(C_OBJ)
	@echo $(C_DEPS)
	@echo $(WORKSPACE)

-include $(C_DEPS)
