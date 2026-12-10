# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: mconreau <mconreau@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/04/29 00:25:55 by mconreau          #+#    #+#              #
#    Updated: 2026/04/29 13:19:40 by mconreau         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

#///// PROJECT : CONFIGURATION ////////////////////////////////////////////////#

# > GENERAL <<<<<<<<<<<<<<

NAME					:=	Sully
PROJECT_TARGET			:=	Sully
PROJECT_SOURCE			:=	.
PROJECT_HEADER			:=


# > COMPILATION <<<<<<<<<<

COMPILE_TARGET			:=	gcc
COMPILE_TARGET_FLAGS	:=	-O3 -fsanitize=address,undefined
COMPILE_OBJECT			:=	nasm
COMPILE_OBJECT_FLAGS	:=	-O3 -f elf64

# > EXTENSIONS <<<<<<<<<<<

EXT_SOURCES				:=	.s
EXT_OBJECTS				:=	.o

#///// PROJECT : SOURCES //////////////////////////////////////////////////////#

SOURCES					:=	$(addprefix $(PROJECT_SOURCE)/, Sully.s)

#///// MAKEFILE : CONFIGURATION ///////////////////////////////////////////////#

# > MESSAGES COLORS <<<<<<

MSG_BCOLOR_FAILURE		:=	\001\e[1;31m\002
MSG_BCOLOR_LOGGING		:=	\001\e[1;37m\002
MSG_BCOLOR_PRIMARY		:=	\001\e[1;36m\002
MSG_BCOLOR_REPORTS		:=	\001\e[1;35m\002
MSG_BCOLOR_SUCCESS		:=	\001\e[1;32m\002
MSG_BCOLOR_WARNING		:=	\001\e[1;33m\002
MSG_NCOLOR_FAILURE		:=	\001\e[0;31m\002
MSG_NCOLOR_LOGGING		:=	\001\e[0;37m\002
MSG_NCOLOR_PRIMARY		:=	\001\e[0;36m\002
MSG_NCOLOR_REPORTS		:=	\001\e[0;35m\002
MSG_NCOLOR_SUCCESS		:=	\001\e[0;32m\002
MSG_NCOLOR_WARNING		:=	\001\e[0;33m\002

# > TERMINAL <<<<<<<<<<<<<

TRM_CONTROL_CLEAR		:=	\001\e[1;1H\e[2J\002
TRM_CONTROL_RESET		:=	\001\e[0m\002

# > VARIABLES <<<<<<<<<<<<

VAR_DISPLAY_NAME		:=	$(shell printf "[%-16s]" "$(NAME)")
VAR_PROJECT_OBJECT		:=	$(SOURCES:%$(EXT_SOURCES)=%$(EXT_OBJECTS))
VAR_INCLUDE_HEADER		:=	$(addprefix -I, $(PROJECT_HEADERS))

#///// MAKEFILE : COMMANDS ////////////////////////////////////////////////////#

$(NAME)				:	$(VAR_PROJECT_OBJECT)
						@$(COMPILE_TARGET) $(COMPILE_TARGET_FLAGS) -o $(PROJECT_TARGET) $(VAR_PROJECT_OBJECT)
						@printf "$(MSG_BCOLOR_SUCCESS)[ ✓ ]"
						@printf "$(MSG_NCOLOR_LOGGING)$(VAR_DISPLAY_NAME)"
						@printf "$(MSG_BCOLOR_SUCCESS) Program compiled successfuly !\n"
						@printf "$(TERM_CONTROL_RESET)"

all					:	$(NAME)

%$(EXT_OBJECTS)		:	%$(EXT_SOURCES)
						@$(COMPILE_OBJECT) $(COMPILE_OBJECT_FLAGS) $(PROJECT_HEADER) $< -o $@
						@printf "$(MSG_BCOLOR_PRIMARY)[ > ]"
						@printf "$(MSG_NCOLOR_LOGGING)$(VAR_DISPLAY_NAME)"
						@printf "$(MSG_BCOLOR_PRIMARY) File compiled ! >"
						@printf "$(MSG_NCOLOR_LOGGING) $@\n"
						@printf "$(TERM_CONTROL_RESET)"

clean				:
						@rm -f $(VAR_PROJECT_OBJECT)
						@printf "$(MSG_BCOLOR_SUCCESS)[ ✓ ]"
						@printf "$(MSG_NCOLOR_LOGGING)$(VAR_DISPLAY_NAME)"
						@printf "$(MSG_BCOLOR_SUCCESS) Objects deleted successfully !\n"
						@printf "$(TERM_CONTROL_RESET)"

fclean				:	clean
						@rm -rf $(PROJECT_TARGET) Sully_*
						@printf "$(MSG_BCOLOR_SUCCESS)[ ✓ ]"
						@printf "$(MSG_NCOLOR_LOGGING)$(VAR_DISPLAY_NAME)"
						@printf "$(MSG_BCOLOR_SUCCESS) Program deleted successfully !\n"
						@printf "$(TERM_CONTROL_RESET)"

re					:	fclean all

.PHONY				:	all clean fclean re
