# Variables
TITLE = mint_pong
SRC = $(wildcard *.lua) assets/

# Run the game
run:
	love .

# Build the .love file
build:
	zip -r $(TITLE).love . -x ".*" && \
	love $(TITLE).love

# Clean build files
clean:
	rm -f $(TITLE).love