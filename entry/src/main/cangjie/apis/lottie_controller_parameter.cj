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
class LottieControlleParameter {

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
                    animationData: this.animationData, // animationData优先级 > path 优先级
                    loop: 10,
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
                        Row(5) {
                            Button('play').id("LottieController-[parameters]01")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.play()
                                }
                            Button('pause').id("LottieController-[parameters]02")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    this.controller.pause()
                                }
                        }

                        Row(5) {
                            Button('lottieId').id("LottieController-[parameters]03")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let str: String = this.controller.lottieId
                                    Hilog.error(0, "lipei", "[参数测试]---------------this.controller.lottieId = ${str}")
                                }
                            Button('isLoaded').id("LottieController-[parameters]04")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let isLoaded = this.controller.isLoaded
                                    if (let Some(v) <- isLoaded) {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.isLoaded = ${isLoaded}")
                                    } else {
                                        Hilog.error(0, "lipei", "[参数测试]---------------this.controller.isLoaded = [取值失败]")
                                    }
                                }
                        }

                        Row(5) {
                            Button('currentFrame').id("LottieController-[parameters]05")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let currentFrame = this.controller.currentFrame
                                    if (let Some(v) <- currentFrame) {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.currentFrame = ${v}")
                                    } else {
                                        Hilog.error(0, "lipei", "[参数测试]---------------this.controller.currentFrame = [取值失败]")
                                    }
                                }
                            Button('currentRawFrame').id("LottieController-[parameters]06")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let currentRawFrame = this.controller.currentRawFrame
                                    if (let Some(v) <- currentRawFrame) {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.currentRawFrame = ${v}")
                                    } else {
                                        Hilog.error(0, "lipei", "[参数测试]---------------this.controller.currentRawFrame = [取值失败]")
                                    }
                                }
                        }

                        Row(5) {
                            Button('firstFrame').id("LottieController-[parameters]07")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let firstFrame = this.controller.firstFrame
                                    if (let Some(v) <- firstFrame) {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.firstFrame = ${v}")
                                    } else {
                                        Hilog.error(0, "lipei", "[参数测试]---------------this.controller.firstFrame = [取值失败]")
                                    }
                                }
                            Button('totalFrames').id("LottieController-[parameters]08")
                                .width(50.percent)
                                .height(35)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    let totalFrames = this.controller.totalFrames
                                    if (let Some(v) <- totalFrames) {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.totalFrames = ${v}")
                                    } else {
                                        Hilog.error(0, "lipei", "[参数测试]---------------this.controller.totalFrames = [取值失败]")
                                    }
                                }
                        }

                        Row(5) {
                            Button('frameRate').id("LottieController-[parameters]09")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let frameRate = this.controller.frameRate
                                     if (let Some(v) <- frameRate) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.frameRate = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.frameRate = [取值失败]")
                                     }
                                 }
                            Button('frameMult').id("LottieController-[parameters]10")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let frameMult = this.controller.frameMult
                                     if (let Some(v) <- frameMult) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.frameMult = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.frameMult = [取值失败]")
                                     }
                                 }
                        }

                        Row(5) {
                            Button('playSpeed').id("LottieController-[parameters]11")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let playSpeed = this.controller.playSpeed
                                     if (let Some(v) <- playSpeed) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.playSpeed = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.playSpeed = [取值失败]")
                                     }
                                 }
                            Button('playDirection').id("LottieController-[parameters]12")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let playDirection = this.controller.playDirection
                                     if (let Some(v) <- playDirection) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.playDirection = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.playDirection = [取值失败]")
                                     }
                                 }
                        }

                        Row(5) {
                            Button('playCount').id("LottieController-[parameters]13")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let playCount = this.controller.playCount
                                     if (let Some(v) <- playCount) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.playCount = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.playCount = [取值失败]")
                                     }
                                 }
                            Button('isPaused').id("LottieController-[parameters]14")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let isPaused = this.controller.isPaused
                                     if (let Some(v) <- isPaused) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.isPaused = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.isPaused = [取值失败]")
                                     }
                                 }
                        }

                        Row(5) {
                            Button('autoplay').id("LottieController-[parameters]15")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let autoplay = this.controller.autoplay
                                     if (let Some(v) <- autoplay) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.autoplay = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.autoplay = [取值失败]")
                                     }
                                 }
                            Button('loop').id("LottieController-[parameters]16")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let loop = this.controller.loop
                                     if (let Some(v) <- loop) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.loop = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.loop = [取值失败]")
                                     }
                                 }
                        }

                        Row(5) {
                            Button('timeCompleted').id("LottieController-[parameters]17")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let timeCompleted = this.controller.timeCompleted
                                     if (let Some(v) <- timeCompleted) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.timeCompleted = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.timeCompleted = [取值失败]")
                                     }
                                 }
                            Button('segmentPos').id("LottieController-[parameters]18")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let segmentPos = this.controller.segmentPos
                                     if (let Some(v) <- segmentPos) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.segmentPos = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.segmentPos = [取值失败]")
                                     }
                                 }
                        }

                        Row(5) {
                            Button('isSubframeEnabled').id("LottieController-[parameters]19")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let isSubframeEnabled = this.controller.isSubframeEnabled
                                     if (let Some(v) <- isSubframeEnabled) {
                                          Hilog.error(0, "lipei", "[参数测试]---------------this.controller.isSubframeEnabled = ${v}")
                                     } else {
                                         Hilog.error(0, "lipei", "[参数测试]---------------this.controller.isSubframeEnabled = [取值失败]")
                                     }
                                 }
                            Button('segments').id("LottieController-[parameters]20")
                                 .width(50.percent)
                                 .height(35)
                                 .shape(ShapeType.Normal)
                                 .onClick {
                                     =>
                                     let segments: Array<(Float64, Float64)> = this.controller.segments
                                     var str: String = "["
                                     for (i in 0..segments.size) {
                                     	let segment = segments[i]
                                         str += "(${segment[0]}, ${segment[1]})"
                                     }
                                     str += "]"
                                     Hilog.error(0, "lipei", "[参数测试]---------------this.controller.segments = ${str}")
                                 }
                        }
                        Row(5) {
                        Button("首页").id("LottieController-[parameters]21")
                            .onClick({
                                evt => Router.back()
                            })
                        }
                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        let buffer: Array<UInt8> = loadPath("animation.json", globalAbilityContext)
        this.animationData = String.fromUtf8(buffer)
        Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
    }

}
