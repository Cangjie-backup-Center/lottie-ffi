package ohos_app_cangjie_entry_test.LLT

import std.unittest.TestClass
import std.unittest.TestPackage
import std.unittest.TestSuite
import std.unittest.UnitTestCase
import std.unittest.common.Configuration
import std.unittest.testmacro.Test
import std.unittest.testmacro.TestCase
import ohos.ui_test.*
import lottie.*

@Test
class TestExample01 {

    @TestCase
    func testSimple0011(): Unit {
        let driver = Driver.create()
        let componentButton1_2 = driver.findComponent(On().id("Test_Lottie_0200"))
        componentButton1_2.click()
        driver.delayMs(2000)

        let componentButton1 = driver.findComponent(On().id("Test_Lottie_0201"))
        componentButton1.click()
        driver.delayMs(2000)
    }

}
