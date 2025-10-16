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
class ReloadApi {

    var controller: LottieController = LottieController()
    @State var animationData: String = ""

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
                    loop: 0,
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
                        Button('reload')
                            .id("reload01")
                            .width(35.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.reload(AnimationConfig(
                                  loop: 1,
                                  autoplay: true,
                                  path: "https://assets7.lottiefiles.com/packages/lf20_sF7uci.json"
                                ))
                            }
                            Button("首页").id("reload02")
                            .onClick({
                                evt => Router.back()
                            })

                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        let buffer: Array<UInt8> = loadPath("floatTest.json", globalAbilityContext)
        this.animationData = String.fromUtf8(buffer)
        Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
    }

}
