################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../board/board.c \
../board/clock_config.c \
../board/peripherals.c \
../board/pin_mux.c 

C_DEPS += \
./board/board.d \
./board/clock_config.d \
./board/peripherals.d \
./board/pin_mux.d 

OBJS += \
./board/board.o \
./board/clock_config.o \
./board/peripherals.o \
./board/pin_mux.o 


# Each subdirectory must supply rules for building sources it contributes
board/%.o: ../board/%.c board/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C Compiler'
	arm-none-eabi-gcc -DCPU_MKE02Z64VQH4 -DCPU_MKE02Z64VQH4_cm0plus -DSERIAL_PORT_TYPE_UART=1 -DSDK_DEBUGCONSOLE=1 -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -D__NEWLIB__ -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\board" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\source" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\lists" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS\m-profile" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console\config" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\drivers" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\uart" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\serial_manager" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\str" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device\periph1" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m0plus -mthumb -D__NEWLIB__ -fstack-usage -specs=nano.specs -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-board

clean-board:
	-$(RM) ./board/board.d ./board/board.o ./board/clock_config.d ./board/clock_config.o ./board/peripherals.d ./board/peripherals.o ./board/pin_mux.d ./board/pin_mux.o

.PHONY: clean-board

