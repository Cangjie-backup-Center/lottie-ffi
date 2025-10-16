package ohos_app_cangjie_entry

internal import ohos.base.LengthProp
internal import ohos.base.Color
internal import ohos.base.BaseLog
internal import ohos.component.*
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import lottie.*
import ohos.component.Button
import ohos.component.ShapeType
import ohos.router.Router

@Entry
@Component
class EntryTest {
    @State
    var message1: String = "test1测试接口"
    var message2: String = "test2测试接口"
    var message3: String = "test3测试接口"
    var message4: String = "test4测试接口"
    var message5: String = "test5测试接口"
    var message6: String = "test6测试接口"
    var message7: String = "test7测试接口"
    var message8: String = "test8测试接口"
    var message9: String = "test9测试接口"
    var message10: String = "test10测试接口"
    var message11: String = "test11测试接口"
    var message12: String = "test12测试接口"
    var message13: String = "test13测试接口"
    var message14: String = "test14测试接口"
    var message15: String = "test15测试接口"
    let scroller = Scroller()
    func build() {
        Column() {
            Stack(Alignment.End) {
                Scroll(this.scroller) {
                    Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Start)) {
                        Button(message1)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test1()
                                message1 = "已完成"
                            }
                        Button(message2)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                message2 = "已完成"
                                test2()
                            }
                        Button(message3)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test3()
                                message3 = "已完成"
                            }
                        Button(message4)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test4()
                                message4 = "已完成"
                            }
                        Button(message5)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test5()
                                message5 = "已完成"
                            }
                        Button(message6)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test6()
                                message6 = "已完成"
                            }
                        Button(message7)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test7()
                                message7 = "已完成"
                            }
                        Button(message8)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test8()
                                message8 = "已完成"
                            }
                        Button(message9)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test9()
                                message9 = "已完成"
                            }
                        Button(message10)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test10()
                                message10 = "已完成"
                            }

                        Button(message11)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test11()
                                message11 = "已完成"
                            }

                        Button(message12)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test12()
                                message12 = "已完成"
                            }

                        Button(message13)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test13()
                                message13 = "已完成"
                            }

                        Button(message14)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test14()
                                message14 = "已完成"
                            }

                        Button(message15)
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                test15()
                                message15 = "已完成"
                            }
                    }.margin(right: 15)
                }
                    .width(90.percent)
                    .scrollBar(BarState.Off)
                    .scrollable(ScrollDirection.Vertical)
                ScrollBar(this.scroller, ScrollBarDirection.Vertical, BarState.Auto) {
                    Text("")
                        .width(20)
                        .height(100)
                        .borderRadius(10)
                        .backgroundColor(0xC0C0C0)
                }
                    .width(20)
                    .backgroundColor(0xededed)
            }
        }
    }
}

 func test1() {
    var src = LottieSource()
    src.play(lottieId:"123")
    src.play(lottieId:"")
}

 func test2() {
    var src = LottieSource()
    src.pause(lottieId:"123")
    src.pause(lottieId:"")
}

 func test3() {
    var src = LottieSource()
    src.stop(lottieId:"123")
    src.stop(lottieId:"")
}

 func test4() {
    var src = LottieSource()
    src.setSpeed(12.0, lottieId:"123")
    src.setSpeed(6.0, lottieId:"")
}

 func test5() {
    var src = LottieSource()
    src.setDirection(1.0, lottieId:"123")
    src.setDirection(-1.0, lottieId:"")
}

 func test6() {
    var src = LottieSource()
    src.togglePause(lottieId:"123")
    src.togglePause(lottieId:"")
}

 func test7() {
    var src = LottieSource()
    src.destroy(lottieId:"123")
    src.destroy()
}

 func test8() {
    var src = LottieSource()
    src.setFrameRate(7.6)
    src.setFrameRate(-6.2)
}

 func test9() {
    var src = LottieSource()
    src.clearFileCache(url:"123")
    src.clearFileCache(url:"")
}

 func test10() {
    var src = LottieSource()
    src.resizeFileCache(1, 6)
    src.resizeFileCache(-1, 10)
}

 func test11() {
    var src = LottieSource()
    src.resizeCache(1, 6)
    src.resizeCache(-1, 10)
}

 func test12() {
    var src = LottieSource()
    src.resizeFileCache(1, 6)
    src.resizeFileCache(-1, 10)
}

 func test13() {
    var src = LottieSource()
    src.clearCache()
}

 func test14() {
    var src = LottieSource()
    src.removeCache("123")
//    src.removeCache("")
}

 func test15() {
    var src = LottieSource()
    let sp = src.renderToImage("", 1.0, 2.4, 6.5)
//    src.release_arraybuffer(sp)
}
