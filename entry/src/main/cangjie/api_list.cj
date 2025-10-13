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

                        Button('happy-216')
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "LottieControllerApi")
                            }

                        Button('牛')
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "bug14")
                            }
                        Button('红包')
                            .width(90.percent)
                            .height(35)
                            .shape(ShapeType.Normal)
                            .onClick {
                                => Router.push(url: "bug34")
                            }

                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)
        }.height(100.percent).width(100.percent)
    }
}
