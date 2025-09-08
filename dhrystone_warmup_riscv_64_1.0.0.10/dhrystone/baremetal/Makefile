
SRC_DIR = ./src
COM_DIR = ./sim
BIN_DIR = ./bin
OBJ_DIR = ./obj

CROSS_COMPILE = riscv64-unknown-linux-gnu-


AS           = $(CROSS_COMPILE)as
LD           = $(CROSS_COMPILE)ld
CC           = clang
CPP          = $(CROSS_COMPILE)cpp

CFLAGS       = -march=rv64imafdcv_zba_zbb_zbc_zbs_zicond_zicbom_zicbop_zicboz_zicsr_zifencei_zihintpause_zawrs_zfa_zacas -mcpu=jupiter -mabi=lp64d -mcmodel=medany -static -g -std=c89 -O2 -ffast-math -fno-common  -lunistd -lm  -I .  #full isa support debug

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

OBJS = boot.o pte.o dhrystone_main.o dhrystone.o

BINS := $(TEST_NAME).elf
BINS := $(addprefix $(BIN_DIR)/, $(BINS))

all: $(BINS)

$(BINS): $(OBJS)
	$(CC) $(LNK_FILE_OPT) $(addprefix $(OBJ_DIR)/, $(OBJS)) -march=rv64imafdc_zba_zbb_zbc_zbs_zicond_zfa -mrelax -O2 -lm  -I . -o $@ -static  #full isa support


dhrystone_main.o:
	$(CC) $(SRC_DIR)/dhrystone_main.c $(CFLAGS) -c -o $(OBJ_DIR)/dhrystone_main.o
dhrystone.o:
	$(CC) $(SRC_DIR)/dhrystone.c $(CFLAGS) -c -o $(OBJ_DIR)/dhrystone.o
boot.o:
	$(CPP) $(COM_DIR)/boot.s $(CFLAGS) | $(AS) -o $(OBJ_DIR)/boot.o

pte.o:
	$(CPP) $(COM_DIR)/pte.s $(CFLAGS) | $(AS) -o $(OBJ_DIR)/pte.o

ifndef TEST
	@echo "ERROR: Please add TEST=xxx"
endif

clean: 
	rm -f $(OBJ_DIR)/*.o $(BIN_DIR)/*.elf 

