ASM=nasm

SRC_BUILD=src
BUILD_DIR=build

$(SRC_BUILD)\main.bin: $(SRC_BUILD)\main.asm 
	$(ASM) $(SRC_BUILD)\main.asm -f bin -o $(BUILD_DIR)\main.bin 

$(BUILD_DIR)\main_floppy.img: $(BUILD_DIR)\main.bin
	cp $(BUILD_DIR)\main.bin $(BUILD_DIR)\main_floppy.img
	truncate -s 1440k $(BUILD_DIR)\main_floppy.img

