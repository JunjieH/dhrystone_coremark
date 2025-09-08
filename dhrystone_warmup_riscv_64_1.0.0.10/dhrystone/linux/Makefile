#
#	Adjust for your system!
#
#	Common options for generic UNIX and Microsoft C (under DOS)
#	are listed here.  You can change them by switching the order,
#	placing the ones you want last.  Pay particular attention to
#	the HZ parameter, which may or may not be listed in some
#	header file on your system, such as <sys/param.h> or <limits.h>
#	(as CLK_TCK).  Even if it is listed, it may be incorrect.
#	Also, some operating systems (notably some (all?) versions
#	of Microport UNIX) lie about the time.  Sanity check with a
#	stopwatch.
#
#	For Microsoft C under DOS, you need a real make, not MSC make,
#	to run this Makefile.  The public domain "ndmake" will suffice.

# C compiler name
ifndef CC
CC = cc
endif

# Timer function, can be TIME/TIMES/CLOCK
ifndef TIMER
TIMER = CLOCK
endif

# Frequency of times(2) clock ticks
ifndef HZ
HZ = 60
endif

# Iterations
ifndef ITERS
ITERS = 500000000
endif

# Whether compiler can assign structs
ifdef NOSTRUCTASSIGN
# Compiler cannot assign structs
STRUCTASSIGN = -DNOSTRUCTASSIGN	
else
# Compiler can assign structs
STRUCTASSIGN =
endif

# Whether compiler has enum type
ifdef NOENUMS
# Compiler doesn't have enum type
ENUMS = -DNOENUMS	
else
# Compiler does have enum type
ENUMS =
endif

# Optimization Level
ifndef OPTIMIZE
OPTIMIZE = -O2 -march=rv64imafdcv_zba_zbb_zbc_zbs_zicond_zicbom_zicbop_zicboz_zicsr_zifencei_zihintpause_zawrs_zfa_zacas -mcpu=jupiter -mabi=lp64d -ffast-math -fno-common
endif

# C Flags
CFLAGS += -std=c89 -w $(OPTIMIZE) -DTIME=${TIMER} -DHZ=$(HZ) -DITERS=${ITERS} $(ENUMS) $(STRUCTASSIGN)

# Linker Flags
LDFLAGS += -static

#
#		You shouldn't need to touch the rest
#
SRC = dhry_1.c dhry_2.c
HDR = dhry.h
PROGS = dry dry_reg

all: $(PROGS)

dry: $(SRC) $(HDR)
		$(CC) $(CFLAGS) $(SRC) $(LDFLAGS) -o $@

dry_reg: $(SRC) $(HDR)
		$(CC) $(CFLAGS) -DREG=register $(SRC) $(LDFLAGS) -o $@

clean:
	-rm -f *.o *.obj dry dry_reg
