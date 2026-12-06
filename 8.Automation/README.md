# Shady Meadows – Selenium Automation

## Project Overview

This project contains Selenium automation test cases for the Shady Meadows B&B website.

The main purpose is to verify the website's important features, including room navigation, booking navigation, location navigation, and the room booking process.

## Tools and Technologies

- Java
- Selenium WebDriver
- TestNG
- Maven
- Eclipse IDE
- Google Chrome

## Automated Test Cases

The following four test cases are automated:

1. **Verify Rooms Section** – Checks whether the Rooms section opens successfully.
2. **Verify Booking Section** – Checks whether the Booking section opens successfully.
3. **Verify Location Section** – Checks whether the Location section opens successfully.
4. **Verify Room Booking** – Selects a room, enters guest details, submits the booking, and verifies the booking confirmation message.

## Project Structure

- `base` – Browser setup and closing.
- `pages` – Website page actions and methods.
- `tests` – TestNG test cases.

## How to Run

1. Clone or download this project.
2. Open the project in Eclipse as an existing Maven project.
3. Make sure Java, Maven dependencies, and Google Chrome are available.
4. Open `HomepageTest.java`.
5. Right-click and select **Run As → TestNG Test**.

## Test Execution Result

Total Test Cases: 4

Passed: 4

Failed: 0

Skipped: 0

## Notes

The automation uses Selenium WebDriver with Java and TestNG. Explicit waits are used to wait for elements before performing actions and verifying results.