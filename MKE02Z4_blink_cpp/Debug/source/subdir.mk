################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CPP_SRCS += \
../source/MKE02Z4_blink_cpp.cpp \
../source/cpp_config.cpp 

C_SRCS += \
../source/semihost_hardfault.c 

CPP_DEPS += \
./source/MKE02Z4_blink_cpp.d \
./source/cpp_config.d 

C_DEPS += \
./source/semihost_hardfault.d 

OBJS += \
./source/MKE02Z4_blink_cpp.o \
./source/cpp_config.o \
./source/semihost_hardfault.o 


# Each subdirectory must supply rules for building sources it contributes
source/%.o: ../source/%.cpp source/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C++ Compiler'
	arm-none-eabi-c++ -DCPU_MKE02Z64VQH4 -DCPU_MKE02Z64VQH4_cm0plus -DSERIAL_PORT_TYPE_UART=1 -DSDK_DEBUGCONSOLE=1 -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -D__NEWLIB__ -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\board" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\source" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\lists" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS\m-profile" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console\config" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\drivers" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\uart" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\serial_manager" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\str" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device\periph1" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fno-rtti -fno-exceptions -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m0plus -mthumb -D__NEWLIB__ -fstack-usage -specs=nano.specs -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '

source/%.o: ../source/%.c source/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C Compiler'
	arm-none-eabi-gcc -DCPU_MKE02Z64VQH4 -DCPU_MKE02Z64VQH4_cm0plus -DSERIAL_PORT_TYPE_UART=1 -DSDK_DEBUGCONSOLE=1 -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -D__NEWLIB__ -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\board" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\source" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\lists" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\CMSIS\m-profile" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console\config" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\drivers" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\uart" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\debug_console" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\component\serial_manager" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities\str" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\utilities" -I"C:\Users\rkavi\Documents\MCUXpressoIDE_25.6.136\workspace\MKE02Z4_blink_cpp\device\periph1" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m0plus -mthumb -D__NEWLIB__ -fstack-usage -specs=nano.specs -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-source

clean-source:
	-$(RM) ./source/MKE02Z4_blink_cpp.d ./source/MKE02Z4_blink_cpp.o ./source/cpp_config.d ./source/cpp_config.o ./source/semihost_hardfault.d ./source/semihost_hardfault.o

.PHONY: clean-source

