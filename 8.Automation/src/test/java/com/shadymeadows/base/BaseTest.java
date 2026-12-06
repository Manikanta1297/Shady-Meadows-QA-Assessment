
package com.shadymeadows.base;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.AfterMethod;

public class BaseTest {

	protected WebDriver driver;

    @BeforeMethod
    public void openBrowser() {

        driver = new ChromeDriver();

        driver.manage().window().maximize();
        driver.get("https://automationintesting.online/");
        try {
            Thread.sleep(5000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }
    @AfterMethod
    public void closeBrowser() {

        driver.quit();
    }
}
