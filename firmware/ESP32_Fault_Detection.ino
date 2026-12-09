
/*
 * Project: AI-Based Electrical Fault Detection System
 * Author: Gregory Oba
 * Platform: ESP32
 * Language: Embedded C/C++
 *
 * Description:
 * Acquires analogue electrical signals using the ESP32 ADC
 * and transmits measurements to MATLAB through UART.
 *
 * Receives fault classification commands from MATLAB
 * and activates visual and audible warning indicators.
 *
 * Communication: UART, 115200 baud
 *
 * System states:
 * 0 - Normal
 * 1 - Moderate fault
 * 2 - Severe fault
 * 3 - No signal
 */

// Hardware pin configuration
const int sensorPin = 35;
const int greenLED = 18;
const int yellowLED = 19;
const int redLED = 21;
const int buzzer = 22;

// Stores the most recently received system state
int currentLevel = -1;

void setup() {

    // Initialise serial communication with MATLAB
    Serial.begin(115200);

    // Configure hardware alert outputs
    pinMode(greenLED, OUTPUT);
    pinMode(yellowLED, OUTPUT);
    pinMode(redLED, OUTPUT);
    pinMode(buzzer, OUTPUT);
}

void loop() {

    // Acquire analogue signal using the ESP32 ADC
    int value = analogRead(sensorPin);

    // Transmit ADC measurement to MATLAB
    Serial.println(value);

    // Check for incoming classification commands
    if (Serial.available() > 0) {

        String input = Serial.readStringUntil('\n');
        input.trim();

        if (input.length() > 0) {
            currentLevel = input.toInt();
        }
    }

    // Maintain the alert corresponding to the current state

    if (currentLevel == 0) {

        // NORMAL: Green LED, buzzer disabled
        digitalWrite(greenLED, HIGH);
        digitalWrite(yellowLED, LOW);
        digitalWrite(redLED, LOW);

        noTone(buzzer);
    }

    else if (currentLevel == 1) {

        // MODERATE: Yellow LED and 2 kHz audible warning
        digitalWrite(greenLED, LOW);
        digitalWrite(yellowLED, HIGH);
        digitalWrite(redLED, LOW);

        tone(buzzer, 2000);
    }

    else if (currentLevel == 2) {

        // SEVERE: Red LED and 3 kHz audible warning
        digitalWrite(greenLED, LOW);
        digitalWrite(yellowLED, LOW);
        digitalWrite(redLED, HIGH);

        tone(buzzer, 3000);
    }

    else if (currentLevel == 3) {

        // NO SIGNAL: Red LED and 1.5 kHz audible warning
        digitalWrite(greenLED, LOW);
        digitalWrite(yellowLED, LOW);
        digitalWrite(redLED, HIGH);

        tone(buzzer, 1500);
    }
}
