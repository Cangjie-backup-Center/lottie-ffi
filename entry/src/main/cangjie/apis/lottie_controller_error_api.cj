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
internal import ohos.system_date_time.SystemDateTime
internal import ohos.ability.*

internal import lottie.*

internal import ohos_app_cangjie_entry.loadPath
internal import ohos_app_cangjie_entry.globalAbilityContext

@Entry
@Component
class LottieControllerErrorApi {

    var lottie_1: LottieSource  = LottieSource ()
    var controller: LottieController = LottieController()
    var controller2: LottieController = LottieController()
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
            Column {
                LottieView(config: AnimationConfig(
                    path: "/data/storage/el1/bundle/entry/resources/resfile/data.json",
                    loop: -1,
                    autoplay: false,
                    //autoplay: true,
                    contentMode: "Contain"//,
                    //controller: this.controller
                ), controller: controller2)
            }.width(50.percent).height(160).backgroundColor(Color.GRAY)


            List() {
                ListItem() {
                    Column(5) {
                        Button('核心功能').width(100.percent).height(35).shape(ShapeType.Normal)
//                            Button('【全局】destroy')
//                                .width(33.percent)
//                                .height(35)
//                                .shape(ShapeType.Normal)
//                                .onClick {
//                                    =>
//                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
//                                    lottie_1.destroy()
//                                }
                             Row() {
                            Button('play').id("LottieController-[Error]01")
                                .width(33.percent)
                                .height(35)
                                .margin(5)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.play()
                                }
                            Button('pause').id("LottieController-[Error]02")
                                .width(33.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .margin(5)
                                .onClick {
                                    =>
                                    this.controller.pause()
                                }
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
                        Button('setSegment[350-0]').id("LottieController-[Error]03")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setSegment(350.0, 0.0)
                            }
                        Button('setSegment[50-150]').id("LottieController-[Error]04")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setSegment(50.0, 150.0)
                            }
                        Button('setSegment[100-200]').id("LottieController-[Error]05")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.setSegment(100.0, 200.0)
                            }

                        Button('playSegments-[立即生效]').id("LottieController-[Error]06")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.playSegments([(180.0, 50.0), (0.0, 180.0)], true)
                            }
                            Row() {
                        Button('resetSegments-[立即生效]').id("LottieController-[Error]07")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.resetSegments(true)
                            }

                        Button('triggerEvent').id("LottieController-[Error]08")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.triggerEvent("")
                            }
                            }
                            Row() {
                         Button('destroy').id("LottieController-[Error]09")
                                .width(33.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .margin(5)
                                .onClick {
                                    =>
                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                    this.controller.destroy()
                                }
                                Button('【全局】destroy').id("LottieController-[Error]10")
                                .width(33.percent)
                                .height(35)
                                .margin(5)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                    Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                                    lottie_1.destroy()
                                }
                            }
                            Button("首页").id("LottieController-[Error]11")
                            .onClick({
                                evt => Router.back()
                            })
                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        ////let buffer: Array<UInt8> = loadPath("floatTest.json", globalAbilityContext)
        //let buffer: Array<UInt8> = loadPath("animation.json", globalAbilityContext)
        //this.animationData = String.fromUtf8(buffer)
        //Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")

        Hilog.error(0, "lipei", "begin------------times = ${SystemDateTime.getCurrentTime(isNano: true)}")
    }

}
