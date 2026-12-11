executables = xbet_gfort.exe xbet_strategy_gfort.exe xbet_2_turns_gfort.exe xbet_n_turns_gfort.exe
FC     = gfortran
FFLAGS = -O0 -Wall -Werror=unused-parameter -Werror=unused-variable -Werror=unused-function -Wno-maybe-uninitialized -Wno-surprising -fbounds-check -static -g -fmodule-private
obj    = kind.o bet.o xbet.o constants.o random.o xbet_strategy.o xbet_2_turns.o xbet_n_turns.o

all: $(executables)

# Compile .f90 to .o
%.o: %.f90
	$(FC) $(FFLAGS) -c $<

xbet_gfort.exe: kind.o bet.o xbet.o
	$(FC) -o xbet_gfort.exe kind.o bet.o xbet.o $(FFLAGS)

xbet_strategy_gfort.exe: kind.o bet.o constants.o random.o xbet_strategy.o
	$(FC) -o xbet_strategy_gfort.exe kind.o bet.o constants.o random.o xbet_strategy.o $(FFLAGS)

xbet_2_turns_gfort.exe: kind.o bet.o xbet_2_turns.o
	$(FC) -o xbet_2_turns_gfort.exe kind.o bet.o xbet_2_turns.o $(FFLAGS)

xbet_n_turns_gfort.exe: kind.o bet.o xbet_n_turns.o
	$(FC) -o xbet_n_turns_gfort.exe kind.o bet.o xbet_n_turns.o $(FFLAGS)

run: $(executables)
	./xbet_gfort.exe
	./xbet_strategy_gfort.exe
	./xbet_2_turns_gfort.exe
	./xbet_n_turns_gfort.exe

clean:
	rm -f $(executables) $(obj)

