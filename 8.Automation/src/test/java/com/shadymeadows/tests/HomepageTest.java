
package com.shadymeadows.tests;

import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import org.testng.Assert;
import org.testng.annotations.Test;

import com.shadymeadows.base.BaseTest;
import com.shadymeadows.pages.HomePage;

public class HomepageTest extends BaseTest {

    //Rooms section
    @Test
    public void verifyRoomsSection() {

        HomePage homePage = new HomePage(driver);

       
        homePage.clickRooms();

        
        Assert.assertTrue(
            driver.getCurrentUrl().contains("#rooms"),
            "Rooms section should open"
        );
    }

   // Booking section
    @Test
    public void verifyBookingSection() {

        HomePage homePage = new HomePage(driver);

      
        homePage.clickBooking();

   
        Assert.assertTrue(
            driver.getCurrentUrl().contains("#booking"),
            "Booking section should open"
        );
    }

    // Location section
    @Test
    public void verifyLocationSection() {

        HomePage homePage = new HomePage(driver);

     
        homePage.clickLocation();

       
        Assert.assertTrue(
            driver.getCurrentUrl().contains("#location"),
            "Location section should open"
        );
    }

    // complete room booking
    @Test
    public void verifyRoomBooking() throws Exception {
    	HomePage homePage = new HomePage(driver);

    
        homePage.clickBookNow();

        
        homePage.enterBookingDetails();

       
        Thread.sleep(5000);

        System.out.println("Current URL: " + driver.getCurrentUrl());

        System.out.println("Page content: " +
            driver.findElement(By.tagName("body")).getText());
}
}
