
SRC_DIR = ../src
COM_DIR = ../sim
BIN_DIR = ../bin
OBJ_DIR = ./obj

LD           = clang
CC           = clang

#CFLAGS       = -march=rv64gc_zifencei -mabi=lp64d -mcmodel=medany -static -g -Ofast -lunistd -lm  -I .
#CFLAGS       = -march=rv64gc_zba_zbb_zbc -mabi=lp64d -mcmodel=medany -static -g -O3 -fno-common -funroll-loops -finline-functions -funroll-all-loops -falign-jumps=8 -falign-loops=8 -finline-limit=1000 -falign-functions=8 -ffast-math -fno-tree-loop-distribute-patterns --param fsm-scale-path-stmts=3 -fno-builtin-pritnf -lunistd -lm  -I .
CFLAGS       = -march=rv64imafdcv_zba_zbb_zbc_zbs_zicond_zicbom_zicbop_zicboz_zicsr_zifencei_zihintpause_zawrs_zfa_zacas -mcpu=jupiter -mabi=lp64d -mcmodel=medany -static -g -std=c89 -O3 -ffast-math -fno-common  -I .  #full isa support debug

LNK_SCRIPT   = $(COM_DIR)/boot.ld
LNK_FILE_OPT = -nostartfiles -Xlinker -T$(LNK_SCRIPT)

ifeq ($(PAGE),1G)
PAGE_FLAG = -DPAGE_1G
endif
ifeq ($(PAGE),2M)
PAGE_FLAG = -DPAGE_2M
endif
ifeq ($(PAGE),4K)
PAGE_FLAG = -DPAGE_4K
endif
CFLAGS += $(PAGE_FLAG)

TEST_NAME = $(TEST)

ifneq ($(SIZE), )
CFLAGS += -D SIZE=$(SIZE)
TEST_NAME += $(subst *,,$(SIZE))
endif

#ifneq ($(STRIDE), )
#CFLAGS += -D STRIDE=$(STRIDE)
#TEST_NAME += STRDIE$(STRIDE)
#endif

ifneq ($(WARMLOOP), )
CFLAGS += -D WARMLOOP=$(WARMLOOP)
TEST_NAME += WARM$(WARMLOOP)
endif

ifneq ($(BENCHLOOP), )
CFLAGS += -D BENCHLOOP=$(BENCHLOOP)
TEST_NAME += LOOP$(BENCHLOOP)
endif

ifneq ($(PAGE), )
#CFLAGS += -D PAGE=$(PAGE)
TEST_NAME += $(PAGE)
endif

EMPTY =
SPACE = $(EMPTY) $(EMPTY)
TEST_NAME := $(subst $(SPACE),_,$(TEST_NAME))

OBJS = boot.o pte.o core_main.o core_state.o core_portme.o core_matrix.o core_list_join.o core_util.o

BINS := $(TEST_NAME).elf
BINS := $(addprefix $(BIN_DIR)/, $(BINS))

all: $(BINS)

$(BINS): $(OBJS)
	$(CC) $(LNK_FILE_OPT) $(addprefix $(OBJ_DIR)/, $(OBJS)) -Ofast -lm  -I . -o $@ -static

core_main.o:
	$(CC) $(SRC_DIR)/core_main.c $(CFLAGS) -c -o $(OBJ_DIR)/core_main.o
core_util.o:
	$(CC) $(SRC_DIR)/core_util.c $(CFLAGS) -c -o $(OBJ_DIR)/core_util.o
core_state.o:
	$(CC) $(SRC_DIR)/core_state.c $(CFLAGS) -c -o $(OBJ_DIR)/core_state.o
core_portme.o:
	$(CC) $(SRC_DIR)/core_portme.c $(CFLAGS) -c -o $(OBJ_DIR)/core_portme.o
core_matrix.o:
	$(CC) $(SRC_DIR)/core_matrix.c $(CFLAGS) -c -o $(OBJ_DIR)/core_matrix.o
core_list_join.o:
	$(CC) $(SRC_DIR)/core_list_join.c $(CFLAGS) -c -o $(OBJ_DIR)/core_list_join.o

boot.o:
	$(CC) $(COM_DIR)/boot.S $(CFLAGS) -c -o $(OBJ_DIR)/boot.o

pte.o:
	$(CC) $(COM_DIR)/pte.S $(CFLAGS) -c -o $(OBJ_DIR)/pte.o

ifndef TEST
	@echo "ERROR: Please add TEST=xxx"
endif

clean: 
	rm -f $(OBJ_DIR)/*.o $(BIN_DIR)/*.elf 

