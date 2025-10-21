/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package ohos_app_cangjie_entry.apis

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*


@Entry
@Component
class Test_Lottie01 {
    var controller: LottieController = LottieController()
    private var caseName: String = "Test_Lottie_01"
    private var animateName: String = "Test_Lottie_01_1"


    func build() {
        Scroll() {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center,
                justifyContent: FlexAlign.Center)) {
                    Column {
                    LottieView(
                        config: AnimationConfig(
                            lottieId: this.animateName,
                            path: "/data/storage/el1/bundle/entry/resources/resfile/data.json",
                            loop: -1,
                            autoplay: true,
                            contentMode: "Contain",
                        ),
                        controller: controller
                    )
                }
                    .width(50.percent)
                    .height(160)
                    .backgroundColor(Color.GRAY)

                Column() {
                     Button("setCurrentFrame").id("Test_Lottie_0101")
                        .onClick {
                        this.controller.setCurrentFrame(2.0)
                        }.margin(top:40)

                        Button("goToAndStop").id("Test_Lottie_0102")
                        .onClick {
                            this.controller.goToAndStop(1.0, Option<Bool>.None)
                        }.margin(top:40)

                        Button("goToAndPlay").id("Test_Lottie_0103")
                        .onClick {
                            this.controller.goToAndPlay(1.0, Option<Bool>.None)
                            let sc = getUniqueId()
                            var spp:CPointer<UInt32> = unsafe {zeroValue<CPointer<UInt32>>()}
                            let sc1 = ArrayBuffer(spp,4)
                        }.margin(top:40)

                        Button('playSegments').id("Test_Lottie_0104")
                            .width(50.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                =>
                                this.controller.playSegments([(180.0, 50.0), (0.0, 180.0)], Option<Bool>.None)
                            }
                    Button("首页").id("Test_Lottie_0105")
                        .onClick({
                            evt =>
                                var scc = LottieController()
                                scc.lottieId = ""
                                if (ContentFIllMode.Top != ContentFIllMode.Cover){
                                    Hilog.error(0, "cwl", "---ContentFIllMode---------不一致")
                                }
                                Router.back()
                        })

                }
            }
        }.scrollBar(BarState.Off).width(100.percent)
    }
}
