///*
// * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
// */
//
package ohos_app_cangjie_entry.apis

import ohos.state_macro_manage.*

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
internal import ohos.resource_manager.*
internal import ohos.router.*
internal import ohos.prompt_action.PromptAction
internal import ohos.hilog.Hilog
internal import ohos.ability.*

internal import lottie.*

internal import ohos_app_cangjie_entry.loadPath
internal import ohos_app_cangjie_entry.globalAbilityContext

@Entry
@Component
class LottieControllerSetContentModeApi {

    var controller: LottieController = LottieController()
    @State var animationData: String = ""

    @State var speedInput: Float64 = -1.0 // 默认播放速度为1
    @State var frameRateInput: Float64 = 10.0

    @State var goToAndStopValue: Float64 = 60.0
    @State var goToAndStopTimeValue: Float64 = 1.0

    @State var goToAndPlayValue: Float64 = 100.0

    func build() {
        Column(10) {
            Row() {
                Image(@r(app.media.back))
                    .width(20)
                    .height(18)
                    .margin(top: 5, left: 5, right: 10)
                    .onClick({
                        event => Router.back()
                    })
                Text('PAG').height(25).fontSize(23)
            }.width(90.percent)


            Column {
                LottieView(config: AnimationConfig(
                    //lottieId: "lottie20250823" + this.getUniqueId(),//TODO:lipei----------
                    /**
                     * TODO:lipei-----------------------------------------------------
                     * libpag 用例中 var path = '/data/storage/el1/bundle/entry/resources/resfile/resfile_test2.pag'
                     */
                    //path: "/data/storage/el1/bundle/entry/resources/rawfile/data.json",
                    animationData: this.animationData, // animationData优先级 > path 优先级
                    loop: -1,
                    autoplay: false,
                    //autoplay: true,
                    contentMode: "Contain"//,
                    //controller: this.controller
                ), controller: controller)
            }.width(50.percent).height(160).backgroundColor(Color.GRAY)


            List() {
                ListItem() {
                    Column(5) {
                        Button('核心功能').width(100.percent).height(35).shape(ShapeType.Normal)
                        //*********************************************************************************
                        //核心功能***************************************************************************
                        //*********************************************************************************
                        // sdkVersion(): String
                        // Get SDK version information.
                        Button('play').id("LottieController-[setContentMode]01")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.play()
                            }
                        Button('pause').id("LottieController-[setContentMode]02")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.pause()
                            }
                        Button('stop').id("LottieController-[setContentMode]03")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.stop()
                            }

                        Button('togglePause').id("LottieController-[setContentMode]04")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.togglePause()
                            }
//                        Button('destroy').id("LottieController-[setContentMode]04")
//                            .width(33.percent)
//                            .height(35)
//                            .shape(ShapeType.Normal)
//                            .onClick {
//                                =>
//                                Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                this.controller.destroy()
//                            }

                        Button('Fill').id("LottieController-[setContentMode]05")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setContentMode("Fill")
                            }
                        Button('Cover').id("LottieController-[setContentMode]06")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setContentMode("Cover")
                            }
                        Button('Top').id("LottieController-[setContentMode]07")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setContentMode("Top")
                            }

                        Button('Bottom').id("LottieController-[setContentMode]08")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setContentMode("Bottom")
                            }
                        Button('Contain').id("LottieController-[setContentMode]09")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setContentMode("Contain")
                            }
                        Button('destroy').id("LottieController-[setContentMode]10")
                            .width(33.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                this.controller.destroy()
                            }
                            Button("首页").id("LottieController-[setContentMode]11")
                            .onClick({
                                evt => Router.back()
                            })


                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        let buffer: Array<UInt8> = loadPath("data.json", globalAbilityContext)
        this.animationData = String.fromUtf8(buffer)
        Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
    }

}
