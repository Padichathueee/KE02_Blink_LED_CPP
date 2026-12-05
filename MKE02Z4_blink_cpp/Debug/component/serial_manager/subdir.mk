################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../component/serial_manager/fsl_component_serial_manager.c \
../component/serial_manager/fsl_component_serial_port_uart.c 

C_DEPS += \
./component/serial_manager/fsl_component_serial_manager.d \
./component/serial_manager/fsl_component_serial_port_uart.d 

OBJS += \
./component/serial_manager/fsl_component_serial_manager.o \
./component/serial_manager/fsl_component_serial_port_uart.o 


# Each subdirectory must supply rules for building sources it contributes
component/serial_manager/%.o: ../component/serial_manager/%.c component/serial_manager/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C Compiler'
	arm-none-eabi-gcc -DCPU_MKE02Z64VQH4 -DCPU_MKE02Z64VQH4_cm0plus -DSERIAL_PORT_TYPE_UART=1 -DSDK_DEBUGCONSOLE=1 -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -D__NEWLIB__ -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\board" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\source" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\lists" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS\m-profile" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console\config" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\drivers" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\uart" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\serial_manager" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\str" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device\periph1" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m0plus -mthumb -D__NEWLIB__ -fstack-usage -specs=nano.specs -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-component-2f-serial_manager

clean-component-2f-serial_manager:
	-$(RM) ./component/serial_manager/fsl_component_serial_manager.d ./component/serial_manager/fsl_component_serial_manager.o ./component/serial_manager/fsl_component_serial_port_uart.d ./component/serial_manager/fsl_component_serial_port_uart.o

.PHONY: clean-component-2f-serial_manager

