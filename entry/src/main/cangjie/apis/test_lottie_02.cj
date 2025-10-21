/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package ohos_app_cangjie_entry.apis

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*

import kit.ImageKit.PixelMap
import kit.ImageKit.createPixelMap
import kit.ImageKit.InitializationOptions
import kit.ImageKit.PixelMapFormat
import kit.ImageKit.Size

import kit.UIKit.Image

@Entry
@Component
class Test_Lottie02 {
    var controller: LottieController = LottieController()
    var lottie_1: LottieSource  = LottieSource ()
//    private var caseName: String = "Test_Lottie_02"
//    private var animateName: String = "Test_Lottie_02_1"
    var urlBitmap: Array<UInt8> = Array<UInt8>()
    let opts = InitializationOptions(editable: true, pixelFormat: RGBA_8888,size: Size(height: 4, width: 6))
    var urlPixMap: PixelMap = createPixelMap(opts)

    protected func aboutToAppear(): Unit {
        urlBitmap = lottie_1.renderToImage("https://assets7.lottiefiles.com/packages/lf20_sF7uci.json", 1.0, 300.0, 300.0)
        urlPixMap = createPixelMap(urlBitmap,InitializationOptions(PixelMapFormat.RGBA_8888,pixelFormat: PixelMapFormat.RGBA_8888,size: Size(height: 300, width: 300)))
        Hilog.error(0, "cwl", "begin---------------this.animationData.size = ${urlBitmap.size}")
    }

    func build() {

        Row() {
        Column() {
          Image(this.urlPixMap)
            .margin(5)
            .backgroundColor(Color.GRAY)
            .objectFit(ImageFit.Fill)
          Text('Url')
        }
        .width(45.percent)
        .height(20.percent)
        Column() {
            Button("首页").id("Test_Lottie_0201")
                .onClick({
                    evt =>
                        Router.back()
                })
            }
      }

    }
}
