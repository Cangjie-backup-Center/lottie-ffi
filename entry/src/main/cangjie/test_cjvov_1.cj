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
class EntryTestC1 {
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
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Start)) {
                Row() {
                Button(message1)
                    .id("test1_index_1")
                    .onClick {
                        =>
                            test1()
                            message1 = "已完成"
                    }
                Button(message2)
                    .id("test1_index_2")
                    .onClick {
                        =>
                            message2 = "已完成"
                            test2()
                    }
                Button(message3)
                    .id("test1_index_3")
                    .onClick {
                        =>
                            test3()
                            message3 = "已完成"
                    }
                    }
                    Row() {
                Button(message4)
                    .id("test1_index_4")
                    .onClick {
                        =>
                            test4()
                            message4 = "已完成"
                    }
                Button(message5)
                    .id("test1_index_5")
                    .onClick {
                        =>
                            test5()
                            message5 = "已完成"
                    }
                    }
                    Row() {
                Button(message6)
                    .id("test1_index_6")
                    .onClick {
                        =>
                            test6()
                            message6 = "已完成"
                    }
                Button(message7)
                    .id("test1_index_7")
                    .onClick {
                        =>
                            test7()
                            message7 = "已完成"
                    }
                    }
                    Row() {
                Button(message8)
                    .id("test1_index_8")
                    .onClick {
                        =>
                            test8()
                            message8 = "已完成"
                    }
                Button(message9)
                    .id("test1_index_9")
                    .onClick {
                        =>
                            test9()
                            message9 = "已完成"
                    }
                    }
                Row() {
                    Button(message10)
                        .id("test1_index_10")
                        .onClick {
                            =>
                                test10()
                                message10 = "已完成"
                        }

                    Button(message11)
                        .id("test1_index_11")
                        .onClick {
                            =>
                                test11()
                                message11 = "已完成"
                        }
                }
                Row() {
                    Button(message12)
                        .id("test1_index_12")
                        .onClick {
                            =>
                                test12()
                                message12 = "已完成"
                        }

                    Button(message13)
                        .id("test1_index_13")
                        .onClick {
                            =>
                                test13()
                                message13 = "已完成"
                        }
                }
                Row() {
                    Button(message14)
                        .id("test1_index_14")
                        .onClick {
                            =>
                                test14()
                                message14 = "已完成"
                        }

                    Button(message15)
                        .id("test1_index_15")
                        .onClick {
                            =>
                                test15()
                                message15 = "已完成"
                        }
                }
                Row() {
                    Button("对话框形式1")
                        .id("EntryTestC_2")
                        .onClick({
                            => Router.push(url: "EntryTestC2")
                        })
                    Button("对话框形式2")
                        .id("EntryTestC_21")
                        .onClick({
                            => Router.push(url: "EntryTestC21")
                        })
                    Button("对话框形式3")
                        .id("EntryTestC_22")
                        .onClick({
                            => Router.push(url: "EntryTestC22")
                        })
                }
                Row() {
                    Button("对话框形式4")
                        .id("EntryTestC_23")
                        .onClick({
                            => Router.push(url: "EntryTestC23")
                        })
                        Button("API列表")
                        .id("EntryView")
                        .onClick({
                            => Router.push(url: "EntryView")
                        })
//                        Button('Test_Lottie_02')
//                        .id("Test_Lottie_0200")
//                        .onClick {
//                            => Router.push(url: "Test_Lottie02")
//                        }
                }
            }.margin(right: 15)
        }
    }
}

