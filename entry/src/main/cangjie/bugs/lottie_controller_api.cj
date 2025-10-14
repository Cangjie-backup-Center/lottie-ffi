///*
// * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
// */
//
package ohos_app_cangjie_entry.bugs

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

internal import ohos.system_date_time.SystemDateTime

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
                        Row(5) {
                            Button('reload')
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
                        }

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
                            Button('destroy')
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

                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        //let buffer: Array<UInt8> = loadPath("floatTest.json", globalAbilityContext)
        //this.animationData = String.fromUtf8(buffer)
        //Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
        Hilog.error(0, "[性能数据]", "[性能数据]-----[happy2016]-[begin]-times = ${SystemDateTime.getCurrentTime(isNano: true)}")
    }

    protected func aboutToDisappear(): Unit {
        this.controller.destroy()
    }

}
