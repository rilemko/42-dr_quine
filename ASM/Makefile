# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: mconreau <mconreau@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/04/29 00:25:55 by mconreau          #+#    #+#              #
#    Updated: 2026/04/29 13:56:10 by mconreau         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

#///// PROJECT : CONFIGURATION ////////////////////////////////////////////////#

# > GENERAL <<<<<<<<<<<<<<

NAME					:=
PROJECT_TARGET			:=
PROJECT_SOURCE			:=
PROJECT_HEADER			:=


# > COMPILATION <<<<<<<<<<

COMPILE_TARGET			:=
COMPILE_TARGET_FLAGS	:=
COMPILE_OBJECT			:=
COMPILE_OBJECT_FLAGS	:=

# > EXTENSIONS <<<<<<<<<<<

EXT_SOURCES				:=
EXT_OBJECTS				:=

#///// PROJECT : SOURCES //////////////////////////////////////////////////////#

SOURCES					:=	$(addprefix $(PROJECT_SOURCE)/,						\
							Colleen												\
							Grace												\
							Sully												\
							)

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

all					:
						@for d in $(SOURCES) ; do \
							$(MAKE) -C ./$${d} --no-print-directory; \
						done

clean				:
						@for d in $(SOURCES) ; do \
							$(MAKE) clean -C ./$${d} --no-print-directory; \
						done

fclean				:	fclean
						@for d in $(SOURCES) ; do \
							$(MAKE) fclean -C ./$${d} --no-print-directory; \
						done

re					:	fclean all

.PHONY				:	all clean fclean re
