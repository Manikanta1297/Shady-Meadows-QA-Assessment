
package com.shadymeadows.pages;

import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.WebDriverWait;

public class HomePage {

    WebDriver driver;

    public HomePage(WebDriver driver) {
        this.driver = driver;
    }

    // Click Rooms
    public void clickRooms() {
        driver.findElement(By.linkText("Rooms")).click();
    }

    // Get complete page text
    public String getPageText() {
        return driver.findElement(By.tagName("body")).getText();
    }

    // Click Booking
    public void clickBooking() {

        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(15));

        WebElement booking = wait.until(
            org.openqa.selenium.support.ui.ExpectedConditions
            .visibilityOfElementLocated(By.cssSelector("a[href='#booking']"))
        );

        JavascriptExecutor js = (JavascriptExecutor) driver;

        js.executeScript("arguments[0].scrollIntoView(true);", booking);
        js.executeScript("arguments[0].click();", booking);
    }

    // Click Location
    public void clickLocation() {

        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(15));

        WebElement location = wait.until(
            org.openqa.selenium.support.ui.ExpectedConditions
            .visibilityOfElementLocated(By.linkText("Location"))
        );

        location.click();
    }

    // Click Book Now
    public void clickBookNow() {

        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(15));

        WebElement bookNow = wait.until(
            org.openqa.selenium.support.ui.ExpectedConditions
            .visibilityOfElementLocated(
                By.cssSelector("a[href*='reservation']")
            )
        );

        JavascriptExecutor js = (JavascriptExecutor) driver;

        js.executeScript("arguments[0].scrollIntoView(true);", bookNow);
        js.executeScript("arguments[0].click();", bookNow);
    }

    // Enter Booking Details
    

public void enterBookingDetails() {

    WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(20));
    JavascriptExecutor js = (JavascriptExecutor) driver;

    
    WebElement reserveNow = wait.until(
        org.openqa.selenium.support.ui.ExpectedConditions
            .visibilityOfElementLocated(By.id("doReservation"))
    );

    js.executeScript(
        "arguments[0].scrollIntoView({block:'center'});", reserveNow
    );

    js.executeScript("arguments[0].click();", reserveNow);

    
    WebElement firstName = wait.until(
        org.openqa.selenium.support.ui.ExpectedConditions
            .visibilityOfElementLocated(By.name("firstname"))
    );

    firstName.sendKeys("Manikanta");
    driver.findElement(By.name("lastname")).sendKeys("Test");
    driver.findElement(By.name("email"))
          .sendKeys("manikanta.test@example.com");
    driver.findElement(By.name("phone"))
          .sendKeys("9876543210");

    System.out.println("Guest details entered successfully.");
}
  
}
