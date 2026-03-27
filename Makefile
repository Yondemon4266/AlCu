NAME = alcu

CC = cc

CFLAGS= -Wall -Wextra -Werror

BUILD_DIR = build

PARSING=parsing

PARSING_FILES=$(PARSING)/parsing.c

C_FILES = $(PARSING_FILES)


O_FILES = $(C_FILES:%.c=$(BUILD_DIR)/%.o)

all: $(NAME)

$(NAME): $(O_FILES)
	$(CC) $(CFLAGS) $(O_FILES)


clean:
	rm -rf $(BUILD_DIR)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re