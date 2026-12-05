# 💡 KE02 LED Blink using C++

A simple embedded C++ project demonstrating LED blinking on the **NXP MKE02 Development Board** using the ARM Cortex-M0+ microcontroller.

This project is intended as a starting point for exploring embedded C++ programming, GPIO configuration, and hardware timer-based LED control on NXP KE02 microcontrollers.

## 🚀 Project Overview

The project implements a basic LED blinking application using C++ on the NXP MKE02 development board.

The LED is controlled using a timer-based approach, generating periodic ON and OFF states.

**Key highlights:**
- Developed using Embedded C++.
- Targeted for the NXP KE02 microcontroller.
- Uses GPIO for LED control.
- Uses the TPM (Timer/PWM Module) for timing.
- Demonstrates basic hardware peripheral configuration.
- Uses C++ features such as `constexpr` and templates.

## 🛠 Hardware Requirements

| Component | Description |
|---|---|
| Development Board | NXP MKE02 Development Board |
| Microcontroller | MKE02Z40M |
| Debug Interface | OpenSDA |
| USB Cable | For programming and debugging |
| LED | Onboard LED |

## 💻 Software Requirements

- MCUXpresso IDE
- C++ Compiler (ARM GCC toolchain)
- NXP KE02 SDK / Device Support
- Windows PC

## ⚙️ Working Principle

The application continuously toggles the LED between ON and OFF states.

The basic operation is:

1. Initialize the required GPIO peripheral.
2. Configure the LED GPIO pin as an output.
3. Initialize the TPM timer module.
4. Generate the required timer interval.
5. Toggle the LED state periodically.
6. Repeat the process continuously.

### LED Blinking Sequence

```text
       Start
         |
         v
   GPIO Initialization
         |
         v
   TPM Timer Initialization
         |
         v
      LED ON
         |
         v
    Timer Delay
         |
         v
      LED OFF
         |
         v
    Timer Delay
         |
         |
         +------ Repeat
```

## 📂 Development Environment

| Parameter | Details |
|---|---|
| Programming Language | C++ |
| MCU Architecture | ARM Cortex-M0+ |
| Microcontroller | NXP MKE02Z40M |
| IDE | MCUXpresso IDE |
| Timer Peripheral | TPM |
| Debug Interface | OpenSDA |

## ▶️ How to Run the Project

1. Clone or download this repository.
2. Open MCUXpresso IDE.
3. Import the project into your workspace.
4. Build the project.
5. Connect the MKE02 development board through USB.
6. Select the appropriate debug configuration.
7. Flash the generated binary to the microcontroller.
8. Run the application and observe the LED blinking.

## 🎯 Learning Objectives

This project demonstrates the fundamentals of:

- Embedded C++ programming.
- ARM Cortex-M0+ microcontroller development.
- GPIO peripheral configuration.
- Hardware timer configuration.
- Timer-based event handling.
- Basic C++ templates and compile-time programming.

⭐ If you find this project useful, feel free to star the repository!

Contributions and suggestions are welcome.
