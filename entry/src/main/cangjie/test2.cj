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
import kit.UIKit.*
import lottie.*
import ohos.component.Button
import ohos.component.ShapeType
import ohos.router.Router
import std.collection.ArrayList
import ohos.hilog.Hilog

@Entry
@Component
class EntryTest2 {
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
                                testLottieController1()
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
                                testLottieController2()
                                message2 = "已完成"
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
                                testLottieController3()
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
                                testLottieController4()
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
                                testLottieController5()
                                message5 = "已完成"
                            }
                        Button("test6测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController6()
                            }
                        Button("test7测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController7()
                            }
                        Button("test8测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController8()
                            }
                        Button("test9测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController9()
                            }
                        Button("test10测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController10()
                            }
                        Button("test11测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController11()
                            }
                        Button("test12测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController12()
                            }
                        Button("test13测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController13()
                            }
                        Button("test14测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController14()
                            }
                        Button("test15测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController15()
                            }
                        Button("test16测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController16()
                            }
                        Button("test17测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController17()
                            }
                        Button("test18测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController18()
                            }
                        Button("test19测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController19()
                            }
                        Button("test20测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController20()
                            }
                        Button("test21测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController21()
                            }
                        Button("test22测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController22()
                            }
                        Button("test23测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController23()
                            }
                        Button("test24测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController24()
                            }
                        Button("test25测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController25()
                            }
                        Button("test26测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController26()
                            }
                        Button("test27测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController27()
                            }
                        Button("test28测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController28()
                            }
                        Button("test29测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController29()
                            }
                        Button("test30测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController30()
                            }
                        Button("test31测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController31()
                            }
                        Button("test32测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController32()
                            }
                        Button("test33测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController33()
                            }
                        Button("test34测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController34()
                            }
                        Button("test35测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController35()
                            }
                        Button("test36测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController36()
                            }
                        Button("test37测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController37()
                            }
                        Button("test38测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController38()
                            }
                        Button("test39测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController39()
                            }
                        Button("test40测试接口")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                =>
                                testLottieController40()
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

func testLottieController1() {
    var src = LottieController()
    let s1 = src.lottieId
    Hilog.error(0, "**cwl**", "------>${s1}")
}

func testLottieController2() {
    var src = LottieController()
    let s1 = src.isLoaded
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController2---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController2--->${s1}")
    }
}

func testLottieController3() {
    var src = LottieController()
    let s1 = src.currentFrame
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController3---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController3--->${s1}")
    }
}

func testLottieController4() {
    var src = LottieController()
//    src.setCurrentFrame(1.0)
//    src.setCurrentFrame(-3.24)
}

func testLottieController5() {
    var src = LottieController()
    let s1 = src.firstFrame
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController6() {
    var src = LottieController()
    src.setCurrentRawFrame(1.0)
//    src.setCurrentFrame(-3.24)
}

func testLottieController7() {
    var src = LottieController()
    let s1 = src.firstFrame
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController8() {
    var src = LottieController()
    let s1 = src.totalFrames
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}
func testLottieController9() {
    var src = LottieController()
    let s1 = src.frameRate
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController10() {
    var src = LottieController()
    let s1 = src.frameMult
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}
func testLottieController11() {
    var src = LottieController()
    let s1 = src.playSpeed
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController12() {
    var src = LottieController()
    let s1 = src.playDirection
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}
func testLottieController13() {
    var src = LottieController()
    let s1 = src.playCount
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController14() {
    var src = LottieController()
    let s1 = src.isPaused
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController15() {
    var src = LottieController()
    let s1 = src.autoplay
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}
func testLottieController16() {
    var src = LottieController()
    let s1 = src.loop
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController17() {
    var src = LottieController()
    let s1 = src.timeCompleted
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController18() {
    var src = LottieController()
    let s1 = src.segmentPos
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}
func testLottieController19() {
    var src = LottieController()
    let s1 = src.isSubframeEnabled
    if (let Some(v) <- s1) {
        Hilog.error(0, "**cwl2**", "--testLottieController5---->${v}")
    } else {
    	Hilog.error(0, "**cwl2**", "---testLottieController5--->${s1}")
    }
}

func testLottieController20() {
    var src = LottieController()
    let s1 = src.play()
}

func testLottieController21() {
    var src = LottieController()
    let s1 = src.stop()
}

func testLottieController22() {
    var src = LottieController()
    let s1 = src.togglePause()
}

func testLottieController23() {
    var src = LottieController()
    let s1 = src.destroy()
}

func testLottieController24() {
    var src = LottieController()
    let s1 = src.pause()
}

func testLottieController25() {
    var src = LottieController()
    let s1 = src.goToAndStop(1.0,true)
}

func testLottieController26() {
    var src = LottieController()
    let s1 = src.goToAndPlay(1.0,true)
}

func testLottieController27() {
    var src = LottieController()
    let s1 = src.setSegment(1.0,2.0)
}
func testLottieController28() {
    var src = LottieController()
    let s1 = src.playSegments(Array<(Float32, Float32)>(),true)
}

func testLottieController29() {
    var src = LottieController()
    let s1 = src.resetSegments(false)
}

func testLottieController30() {
    var src = LottieController()
    let s1 = src.setSpeed(1.6)
}

func testLottieController31() {
    var src = LottieController()
    let s1 = src.setDirection(2)
}
func testLottieController32() {
    var src = LottieController()
    let s1 = src.setSubframe(false)
}

func testLottieController33() {
    var src = LottieController()
    let s1 = src.getDuration(false)
}
func testLottieController34() {
    var src = LottieController()
    let s1 = src.triggerEvent("enterFrame")
}

func testLottieController35() {
    var onDrawFrame: CFunc<() -> Unit> = { => () }
    var src = LottieController()
    let s1 = src.addEventListener("enterFrame",onDrawFrame)
}
func testLottieController36() {
    var onDrawFrame23: CFunc<() -> Unit> = { => () }
    var src = LottieController()
//    let s1 = src.removeEventListener("enterFrame",onDrawFrame23)
}

func testLottieController37() {
    var src = LottieController()
    let s1 = src.changeColor("",Array<Float64>(),Array<Float64>())
}

func testLottieController38() {
    var src = LottieController()
    let s1 = src.setContentMode("Bottom")
}

func testLottieController39() {
    var src = LottieController()
    let s1 = src.setFrameRate(1.2)
}

func testLottieController40() {
    var src = LottieController()
    let s1 = src.reload(AnimationConfig())
}