#include <stdio.h>

#include "board.h"
#include "peripherals.h"
#include "pin_mux.h"
#include "clock_config.h"
#include "fsl_debug_console.h"
#include "fsl_gpio.h"
#include "fsl_tpm.h"

/* ============================================================
 * GPIO LED Template
 * ============================================================ */

template<gpio_port_num_t portnum, uint32_t PIN>
class Led
{
public:

    static constexpr uint32_t PinNumber = PIN;

    static void On()
    {
        /* RGB LED is active LOW */
        GPIO_PinWrite(portnum, PIN, 0U);
    }

    static void Off()
    {
        GPIO_PinWrite(portnum, PIN, 1U);
    }

    static void Toggle()
    {
        GPIO_PortToggle(portnum, (1UL << PIN));
    }
};

/* ============================================================
 * Green LED Type
 * ============================================================ */

using BlueLed =
    Led<
		BOARD_INITLEDSPINS_PTE7_BLUE_GPIO_PORT,
        BOARD_INITLEDSPINS_PTE7_BLUE_PIN
>
;

using GreenLed =
    Led<
		BOARD_INITLEDSPINS_PTH2_GREEN_GPIO_PORT,
        BOARD_INITLEDSPINS_PTH2_GREEN_PIN
>
;

using RedLed =
    Led<
		BOARD_INITLEDSPINS_PTH1_RED_GPIO_PORT,
        BOARD_INITLEDSPINS_PTH1_RED_PIN
>
;

/* ============================================================
 * Timer Constants
 * ============================================================ */

namespace TimerConfig
{
    constexpr uint32_t InterruptPeriodUs = 1000U;
    constexpr uint32_t BlinkPeriodMs    = 1000U;
}

/* ============================================================
 * Global Counter
 * ============================================================ */

volatile uint32_t g_msCounter = 0U;

/* ============================================================
 * TPM0 Interrupt
 * ============================================================ */

extern "C"
void TPM0_IRQHandler(void)
{
    /* Clear timer overflow flag */
    TPM_ClearStatusFlags(TPM0, kTPM_TimeOverflowFlag);

    ++g_msCounter;

    if (g_msCounter >= TimerConfig::BlinkPeriodMs)
    {
        g_msCounter = 0U;

        BlueLed::Toggle();
    }

    SDK_ISR_EXIT_BARRIER;
}

/* ============================================================
 * Main
 * ============================================================ */

int main(void)
{
    /* Board initialization */

    BOARD_InitBootPins();
    BOARD_InitBootClocks();
    BOARD_InitBootPeripherals();

#ifndef BOARD_INIT_DEBUG_CONSOLE_PERIPHERAL

    BOARD_InitDebugConsole();

#endif

    /* Initialize LED pins */

    BOARD_InitLEDsPins();

    /* ========================================================
     * TPM Configuration
     * ======================================================== */

    tpm_config_t tpmConfig;

    TPM_GetDefaultConfig(&tpmConfig);

    TPM_Init(TPM0, &tpmConfig);

    constexpr uint32_t TimerPeriodUs =
        TimerConfig::InterruptPeriodUs;

    const uint32_t timerCounts =
        USEC_TO_COUNT(
            TimerPeriodUs,
            CLOCK_GetFreq(kCLOCK_BusClk)
        );

    TPM_SetTimerPeriod(
        TPM0,
        timerCounts
    );

    /* Enable TPM overflow interrupt */

    TPM_EnableInterrupts(
        TPM0,
        kTPM_TimeOverflowInterruptEnable
    );

    EnableIRQ(TPM0_IRQn);

    /* Start TPM */

    TPM_StartTimer(
        TPM0,
        kTPM_SystemClock
    );

    /* Start with LED OFF */

    BlueLed::Off();

    while (true)
    {
        /*
         * Main application
         *
         * LED blinking is handled by TPM0 interrupt.
         */
        __asm volatile ("wfi");
    }
}
