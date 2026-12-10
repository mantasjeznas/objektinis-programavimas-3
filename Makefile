CXX = g++
OPT ?= -O2
CXXFLAGS = -std=c++17 $(OPT)
HEADERS = Zmogus.h Studentas.h Pagalbiniai.h Failai.h Meniu.h

programa: main.o Failai.o Pagalbiniai.o
	$(CXX) $(CXXFLAGS) main.o Failai.o Pagalbiniai.o -o programa

%.o: %.cpp $(HEADERS) flags.tmp
	$(CXX) $(CXXFLAGS) -c $< -o $@

flags.tmp: FORCE
	@echo '$(CXXFLAGS)' | cmp -s - $@ || echo '$(CXXFLAGS)' > $@

FORCE:

pagalbiniai.dll: Pagalbiniai.cpp Pagalbiniai.h
	$(CXX) $(CXXFLAGS) -shared -static Pagalbiniai.cpp -o pagalbiniai.dll

programa.exe: main.cpp Failai.cpp pagalbiniai.dll $(HEADERS)
	$(CXX) $(CXXFLAGS) -static main.cpp Failai.cpp pagalbiniai.dll -o programa.exe

clean:
	rm -f *.o programa flags.tmp
