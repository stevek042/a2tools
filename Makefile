.PHONY:all clean

SRC=a2tools.c
UTIL=a2tools
TOOLS=a2ls a2in a2out a2rm

all:$(TOOLS) ;

clean:
	rm $(UTIL) $(TOOLS)


$(UTIL): $(SRC)
	$(CC) $< -o $@

$(TOOLS):$(UTIL)
	ln -s $< $@

