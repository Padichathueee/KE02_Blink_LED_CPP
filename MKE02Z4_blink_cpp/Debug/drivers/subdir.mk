################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../drivers/fsl_clock.c \
../drivers/fsl_common.c \
../drivers/fsl_common_arm.c \
../drivers/fsl_gpio.c \
../drivers/fsl_port.c \
../drivers/fsl_tpm.c \
../drivers/fsl_uart.c 

C_DEPS += \
./drivers/fsl_clock.d \
./drivers/fsl_common.d \
./drivers/fsl_common_arm.d \
./drivers/fsl_gpio.d \
./drivers/fsl_port.d \
./drivers/fsl_tpm.d \
./drivers/fsl_uart.d 

OBJS += \
./drivers/fsl_clock.o \
./drivers/fsl_common.o \
./drivers/fsl_common_arm.o \
./drivers/fsl_gpio.o \
./drivers/fsl_port.o \
./drivers/fsl_tpm.o \
./drivers/fsl_uart.o 


# Each subdirectory must supply rules for building sources it contributes
drivers/%.o: ../drivers/%.c drivers/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C Compiler'
	arm-none-eabi-gcc -DCPU_MKE02Z64VQH4 -DCPU_MKE02Z64VQH4_cm0plus -DSERIAL_PORT_TYPE_UART=1 -DSDK_DEBUGCONSOLE=1 -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -D__NEWLIB__ -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\board" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\source" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\lists" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS\m-profile" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console\config" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\drivers" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\uart" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\serial_manager" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\str" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device\periph1" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m0plus -mthumb -D__NEWLIB__ -fstack-usage -specs=nano.specs -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-drivers

clean-drivers:
	-$(RM) ./drivers/fsl_clock.d ./drivers/fsl_clock.o ./drivers/fsl_common.d ./drivers/fsl_common.o ./drivers/fsl_common_arm.d ./drivers/fsl_common_arm.o ./drivers/fsl_gpio.d ./drivers/fsl_gpio.o ./drivers/fsl_port.d ./drivers/fsl_port.o ./drivers/fsl_tpm.d ./drivers/fsl_tpm.o ./drivers/fsl_uart.d ./drivers/fsl_uart.o

.PHONY: clean-drivers

