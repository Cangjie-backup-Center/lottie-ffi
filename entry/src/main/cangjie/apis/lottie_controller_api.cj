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
class LottieControllerApi {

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
                    path: "/data/storage/el1/bundle/entry/resources/resfile/data.json",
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
//                        Row(5) {
//                            Button('reload')
//                                .width(35.percent)
//                                .height(35)
//                                .shape(ShapeType.Normal)
//                                .onClick {
//                                    =>
//                                    this.controller.reload(AnimationConfig(
//                                      loop: 2,
//                                      autoplay: true,
//                                      path: "https://assets7.lottiefiles.com/packages/lf20_sF7uci.json"
//                                    ))
//                                }
//                        }

                        Row(5) {
                            Button('play')
                                .width(33.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.play()
                                }
                            Button('pause')
                                .width(33.percent)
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
                        }

                        Row(5) {
                            Button('stop')
                            .id("LottieController01")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.stop()
                                }
                            Button('togglePause')
                            .id("LottieController02")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.togglePause()
                                }
                        }

                        Row(5) {
                            Button('goToAndStop')
                            .id("LottieController03")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.goToAndStop(this.goToAndStopValue, true)
                                }
                            Button('goToAndPlay')
                            .id("LottieController04")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.goToAndPlay(this.goToAndPlayValue, true)
                                }
                        }

                        Row(5) {
                            Button('setSpeed')
                            .id("LottieController05")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.setSpeed(speedInput)
                                }
                        }

                        Row(5) {
                            Button('setDirection(1)')
                            .id("LottieController06")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.setDirection(1)
                                }
                            Button('setDirection(-1)')
                            .id("LottieController07")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.setDirection(-1)
                                }
                        }

                        Row(5) {
                            Button('setSubframe-使用子帧')
                            .id("LottieController08")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.setSubframe(true)
                                }
                            Button('setSubframe-[不]使用子帧')
                            .id("LottieController09")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.setSubframe(false)
                                }
                        }

                        Row(5) {
                            Button('getDuration-获取动画播放[帧数]')
                            .id("LottieController10")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let res: Option<Float64> = this.controller.getDuration(true)
                                    if (let Some(v) <- res) {
                                        Hilog.error(0, "lipei", "begin---------------getDuration-获取动画播放[帧数] = ${v}")
                                    }
                                }
                            Button('getDuration-获取动画播放[时间]')
                            .id("LottieController11")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let res: Option<Float64> = this.controller.getDuration(false)
                                    if (let Some(v) <- res) {
                                        Hilog.error(0, "lipei", "begin---------------getDuration-获取动画播放[时间] = ${v}")
                                    }
                                }
                        }

                        Row(5) {
                            Button('setFrameRate')
                            .id("LottieController12")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.setFrameRate(this.frameRateInput)
                                }
                        }
                        Row(5) {
                            Button('reload')
                            .id("LottieController13")
                                .width(35.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.reload(AnimationConfig(
                                      loop: 2,
                                      autoplay: true,
                                      path: "https://assets7.lottiefiles.com/packages/lf20_sF7uci.json"
                                    ))
                                }

                                Button('destroy')
                                .id("LottieController14")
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
                        }
                        Button("首页").id("LottieController15")
                            .onClick({
                                evt => Router.back()
                            })

                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        //let buffer: Array<UInt8> = loadPath("floatTest.json", globalAbilityContext)
        //this.animationData = String.fromUtf8(buffer)
        //Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
        Hilog.error(0, "[性能数据]", "begin------------times = ${SystemDateTime.getCurrentTime(isNano: true)}")
    }

}
