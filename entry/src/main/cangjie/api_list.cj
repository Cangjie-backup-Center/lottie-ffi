///*
// * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
// */
//
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import kit.LocalizationKit.*
import ohos.component.Image
import ohos.component.List
import ohos.router.Router
import ohos.component.ListItem
import ohos.component.Button
import ohos.component.ShapeType
import ohos.component.BarState

@Entry
@Component
class ApiList {
    func build() {
        Column(20) {
            Row() {
                Image(@r(app.media.back))
                    .width(20)
                    .height(18)
                    .margin(top: 5, left: 5, right: 10)
                    .onClick({
                        event => Router.back()
                    })
                Text('API列表').height(25).fontSize(23)
            }.width(90.percent)
            List() {
                ListItem() {
                    Column(5) {

                        Button('PAG')
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "PAGApi")
                            }

                        Button('reload')
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .id("reload00")
                            .onClick {
                                => Router.push(url: "ReloadApi")
                            }

                        Button('LottieController')
                            .id("LottieController00")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "LottieControllerApi")
                            }
                        Button('LottieController-[parameters]')
                        .id("LottieController-[parameters]00")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "LottieControlleParameter")
                            }
                        Button('LottieController-[setContentMode]')
                        .id("LottieController-[setContentMode]00")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "LottieControllerSetContentModeApi")
                            }
                        Button('LottieController-[Listener]')
                        .id("LottieController-[Listener]00")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "LottieControllerListenerApi")
                            }
                        Button('LottieController-[changeColor]')
                        .id("LottieController-[changeColor]00")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "LottieControllerChangeColorApi")
                            }
                        Button('LottieController-[Error]')
                        .id("LottieController-[Error]00")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "LottieControllerErrorApi")
                            }
                        Button('bug-14')
                        .id("bug-1400")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "bug14")
                            }
                        Button('bug-34')
                        .id("bug-3400")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "bug34")
                            }
                        Button('Test_Lottie_01')
                        .id("Test_Lottie_0100")
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "Test_Lottie01")
                            }
//                        Button('Test_Lottie_02')
//                        .id("Test_Lottie_0200")
//                            .width(90.percent)
//                            .height(35)
//                            .shape(ShapeType.Normal)
//                            .onClick {
//                                => Router.push(url: "Test_Lottie02")
//                            }
                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }
}
