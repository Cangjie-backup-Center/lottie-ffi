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
class LottieControllerChangeColorApi {

    var controller: LottieController = LottieController()
    @State var animationData: String = ""

    @State var speedInput: Float64 = -1.0 // 默认播放速度为1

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
                    path: "/data/storage/el1/bundle/entry/resources/resfile/animation.json",
                    //animationData: this.animationData, // animationData优先级 > path 优先级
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
                        Button('play').id("LottieController-[changeColor]01")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.play()
                            }
                        Button('pause').id("LottieController-[changeColor]02")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.pause()
                            }
//                            Button('destroy')
//                                .width(33.percent)
//                                .height(35)
//                                .shape(ShapeType.Normal)
//                                .onClick {
//                                    =>
//                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                    this.controller.destroy()
//                                }
                        Button('changeColor').id("LottieController-[changeColor]03")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                Hilog.error(0, "lipei", "[changeColor测试]---------------------------------------")
                                this.controller.changeColor("**.Layer 1 Outlines.**", [13.0, 211.0, 107.0, 100.0], Array<Float64>())
                                //this.controller.changeColor("**.Layer1Outlines.**", [13.0, 211.0, 107.0, 100.0], Array<Float64>())
                            }
                            Button('destroy').id("LottieController-[changeColor]04")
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
                                Button("首页").id("LottieController-[changeColor]05")
                            .onClick({
                                evt => Router.back()
                            })

                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        let buffer: Array<UInt8> = loadPath("animation.json", globalAbilityContext)
        this.animationData = String.fromUtf8(buffer)
        Hilog.error(0, "lipei", "[changeColor测试]-begin---------------this.animationData.size = ${this.animationData.size}")
    }

}
