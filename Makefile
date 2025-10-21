CC = gcc
CFLAGS = -Wall -g
PICFLAGS = -fPIC
LDFLAGS =
LDLIBS_DYNAMIC = -ldl
LIBDIR = lib
PROF_FLAGS = -pg

TARGET_STATIC = main_static
TARGET_SHARED = main_shared
TARGET_DYNAMIC = main_dynamic
TARGET_STATIC_PROF = main_static_prof

CALC_SRCS = add.c sub.c mul.c div.c
CALC_OBJS = $(CALC_SRCS:.c=.o)
CALC_OBJS_PIC = $(CALC_SRCS:.c=_pic.o)

STATIC_LIB = $(LIBDIR)/libcalc.a
SHARED_LIB = $(LIBDIR)/libcalc.so

all: $(TARGET_STATIC) $(TARGET_SHARED) $(TARGET_DYNAMIC) $(TARGET_STATIC_PROF)

$(LIBDIR):
	mkdir -p $(LIBDIR)

$(STATIC_LIB): $(LIBDIR) $(CALC_OBJS)
	ar rcs $@ $(CALC_OBJS)
	@echo "정적 라이브러리 '$@' 생성 완료."

$(SHARED_LIB): $(LIBDIR) $(CALC_OBJS_PIC)
	$(CC) -shared -o $@ $(CALC_OBJS_PIC)
	@echo "공유 라이브러리 '$@' 생성 완료."

$(TARGET_STATIC): main.o $(STATIC_LIB)
	$(CC) $(LDFLAGS) main.o $(STATIC_LIB) -o $@
	@echo "정적 실행 파일 '$@' 생성 완료."

$(TARGET_SHARED): main.o $(SHARED_LIB)
	$(CC) $(LDFLAGS) main.o -L$(LIBDIR) -lcalc -Wl,-rpath='$(CURDIR)/$(LIBDIR)' -o $@
	@echo "공유 실행 파일 '$@' 생성 완료."

$(TARGET_DYNAMIC): main_dynamic.c calc.h
	$(CC) $(CFLAGS) main_dynamic.c -o $@ $(LDFLAGS) $(LDLIBS_DYNAMIC)
	@echo "동적 로딩 실행 파일 '$@' 생성 완료."

$(TARGET_STATIC_PROF): main_prof.o $(STATIC_LIB)
	$(CC) $(PROF_FLAGS) $(LDFLAGS) main_prof.o -L$(LIBDIR) -lcalc -o $@
	@echo "프로파일링용 정적 실행 파일 '$@' 생성 완료."

%.o: %.c calc.h
	$(CC) $(CFLAGS) -c $< -o $@

%_pic.o: %.c calc.h
	$(CC) $(CFLAGS) $(PICFLAGS) -c $< -o $@

main_prof.o: main.c calc.h
	$(CC) $(PROF_FLAGS) $(CFLAGS) -c main.c -o main_prof.o

clean:
	rm -f $(TARGET_STATIC) $(TARGET_SHARED) $(TARGET_DYNAMIC) $(TARGET_STATIC_PROF) *.o *_pic.o gmon.out
	rm -rf $(LIBDIR)
	@echo "생성된 파일들을 정리했습니다."

.PHONY: all clean
