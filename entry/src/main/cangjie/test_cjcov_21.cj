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
class EntryTestC21 {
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
//            Stack(Alignment.End) {
//                Scroll(this.scroller) {
                    Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Start)) {
//                        Button(message1)
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .id("test2_index_1")
//                            .onClick {
//                                =>
//                                    testLottieController1()
//                                    message1 = "已完成"
//                            }
//                        Button(message2)
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .id("test2_index_2")
//                            .onClick {
//                                =>
//                                    testLottieController2()
//                                    message2 = "已完成"
//                            }
//                        Button(message3)
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .id("test2_index_3")
//                            .onClick {
//                                =>
//                                    testLottieController3()
//                                    message3 = "已完成"
//                            }
//                        Button(message4)
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .id("test2_index_4")
//                            .onClick {
//                                =>
//                                    testLottieController4()
//                                    message4 = "已完成"
//                            }
//                        Button(message5)
//                            .id("test2_index_5")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                =>
//                                    testLottieController5()
//                                    message5 = "已完成"
//                            }
//                        Button("test6测试接口")
//                            .id("test2_index_6")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController6()
//                            }
//                        Button("test7测试接口")
//                            .id("test2_index_7")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController7()
//                            }
//                        Button("test8测试接口")
//                            .id("test2_index_8")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController8()
//                            }
//                        Button("test9测试接口")
//                            .id("test2_index_9")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController9()
//                            }
//                        Button("test10测试接口")
//                            .id("test2_index_10")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController10()
//                            }
//                        Button("test11测试接口")
//                            .id("test2_index_11")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController11()
//                            }
//                        Button("test12测试接口")
//                            .id("test2_index_12")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController12()
//                            }
//                        Button("test13测试接口")
//                            .id("test2_index_13")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController13()
//                            }
//                        Button("test14测试接口")
//                            .id("test2_index_14")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController14()
//                            }
//                        Button("test15测试接口")
//                            .id("test2_index_15")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController15()
//                            }
                        Button("test16测试接口")
                            .id("test2_index_16")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController16()
                            }
                        Button("test17测试接口")
                            .id("test2_index_17")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController17()
                            }
                        Button("test18测试接口")
                            .id("test2_index_18")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController18()
                            }
                        Button("test19测试接口")
                            .id("test2_index_19")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController19()
                            }
                        Button("test20测试接口")
                            .id("test2_index_20")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController20()
                            }
                        Button("test21测试接口")
                            .id("test2_index_21")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController21()
                            }
                        Button("test22测试接口")
                            .id("test2_index_22")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController22()
                            }
                        Button("test23测试接口")
                            .id("test2_index_23")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController23()
                            }
                        Button("test24测试接口")
                            .id("test2_index_24")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController24()
                            }
                        Button("test25测试接口")
                            .id("test2_index_25")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController25()
                            }
                        Button("test26测试接口")
                            .id("test2_index_26")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController26()
                            }
                        Button("test27测试接口")
                            .id("test2_index_27")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController27()
                            }
                        Button("test28测试接口")
                            .id("test2_index_28")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController28()
                            }
                        Button("test29测试接口")
                            .id("test2_index_29")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController29()
                            }
                        Button("test30测试接口")
                            .id("test2_index_30")
                            .width(80.percent)
                            .height(60)
                            .backgroundColor(0x3366CC)
                            .borderRadius(15)
                            .fontSize(16)
                            .margin(top: 30)
                            .shape(ShapeType.Capsule)
                            .onClick {
                                => testLottieController30()
                            }
                            Button("首页").id("anchorshouye21").onClick({
                                evt => Router.back()
                            })
//                        Button("test31测试接口")
//                            .id("test2_index_31")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController31()
//                            }
//                        Button("test32测试接口")
//                            .id("test2_index_32")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController32()
//                            }
//                        Button("test33测试接口")
//                            .id("test2_index_33")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController33()
//                            }
//                        Button("test34测试接口")
//                            .id("test2_index_34")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController34()
//                            }
//                        Button("test35测试接口")
//                            .id("test2_index_35")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController35()
//                            }
//                        Button("test36测试接口")
//                            .id("test2_index_36")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController36()
//                            }
//                        Button("test37测试接口")
//                            .id("test2_index_37")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController37()
//                            }
//                        Button("test38测试接口")
//                            .id("test2_index_38")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController38()
//                            }
//                        Button("test39测试接口")
//                            .id("test2_index_39")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController39()
//                            }
//                        Button("test40测试接口")
//                            .id("test2_index_40")
//                            .width(80.percent)
//                            .height(60)
//                            .backgroundColor(0x3366CC)
//                            .borderRadius(15)
//                            .fontSize(16)
//                            .margin(top: 30)
//                            .shape(ShapeType.Capsule)
//                            .onClick {
//                                => testLottieController40()
//                            }
                    }.margin(right: 15)
//                }
//                    .width(90.percent)
//                    .scrollBar(BarState.Off)
//                    .scrollable(ScrollDirection.Vertical)
//            }
        }
    }
}

