# CyberSafe – Password & Message Security System

**An 8086 Assembly Language Project | EMU8086**

## About the Project

CyberSafe is a menu-driven cybersecurity application developed using 8086 Assembly Language in EMU8086. The project demonstrates basic cybersecurity concepts through an interactive text-based interface.

It provides users with password strength evaluation, message encryption and decryption, and a cybersecurity awareness quiz. The system uses assembly language concepts such as registers, loops, conditional jumps, procedures, memory buffers, and interrupts.

## Features

### 1. Password Strength Checker
- Accepts a password from the user.
- Checks for uppercase and lowercase letters.
- Identifies numeric digits and special characters.
- Evaluates password length.
- Classifies passwords as Weak, Medium, or Strong.

### 2. Message Encryption
- Uses the Caesar Cipher algorithm.
- Shifts alphabetic characters by 3 positions.
- Converts readable messages into an encoded format.

### 3. Message Decryption
- Reverses the Caesar Cipher encryption.
- Uses a shift of -3 to restore the original message.

### 4. Cybersecurity Quiz
- Includes three multiple-choice questions.
- Checks users' selected answers against predefined correct answers.
- Calculates and displays the final score out of 3.

### 5. Interactive User Interface
- Menu-driven navigation.
- Text and background color formatting.
- Screen clearing and cursor positioning.
- User-friendly prompts and result messages.

## Technologies Used

- **Programming Language:** 8086 Assembly Language
- **Development Environment:** EMU8086
- **Processor Architecture:** 8086
- **Interrupts:** DOS INT 21h and BIOS INT 10h
- **Encryption Algorithm:** Caesar Cipher

## How It Works

1. The program starts by initializing the data segment.
2. The main menu displays all available features.
3. The user selects an option.
4. The selected module performs its respective operation.
5. The result is displayed on the screen.
6. The user can return to the main menu or exit the program.

## Project Structure

- **Main Menu:** Controls program navigation.
- **Password Checker:** Evaluates password characteristics.
- **Encryption Module:** Encrypts messages using Caesar Cipher.
- **Decryption Module:** Restores encrypted messages.
- **Quiz Module:** Tests basic cybersecurity knowledge.
- **Utility Procedures:** Handle input, output, screen formatting, and keyboard interaction.

## Learning Outcomes

Through this project, we practiced:

- 8086 Assembly Language programming.
- Register operations and memory addressing.
- Conditional jumps and looping.
- Procedures and stack operations.
- DOS and BIOS interrupts.
- Basic encryption and decryption concepts.
- Modular program development.

## Team Project

This project was developed collaboratively as part of our academic coursework to apply fundamental concepts of Assembly Language Programming.

**Contributors:**  
Team Member 1: **Ammal Rizwan**
Team Member 2: **Karishma Qudrat**

## Important Note

The Caesar Cipher is a basic educational encryption technique. It is included to demonstrate the fundamentals of encryption and decryption and is not suitable for protecting real-world sensitive information.

## Conclusion

CyberSafe combines fundamental cybersecurity concepts with 8086 Assembly Language programming. It provides a practical demonstration of password evaluation, basic message encryption, decryption, and cybersecurity awareness through a single interactive application.
