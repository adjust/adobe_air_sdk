package {
    import com.adjust.sdk.Adjust;
    import com.adjust.sdk.AdjustConfig;
    import com.adjust.sdk.AdjustThirdPartySharing;
    import com.adjust.sdk.AdjustEnvironment;
    import com.adjust.sdk.AdjustLogLevel;
    import com.adjust.test.AdjustTest;

    import flash.display.GradientType;
    import flash.display.Screen;
    import flash.display.Sprite;
    import flash.display.StageAlign;
    import flash.display.StageScaleMode;
    import flash.events.Event;
    import flash.geom.Matrix;
    import flash.geom.Rectangle;
    import flash.system.Capabilities;
    import flash.text.TextField;
    import flash.text.TextFieldAutoSize;
    import flash.text.TextFormat;
    import flash.text.TextFormatAlign;

    public class Main extends Sprite {
        // Android: HTTPS with port 8443 is used with a physical device.
        // iOS: HTTP with port 8080 is used with a physical device.
        public static var ipAddress:String = '192.168.86.142';
        public static var isIos:Boolean = Capabilities.version.indexOf('IOS') == 0;
        public static var baseUrl:String = isIos ? 'http://' + ipAddress + ':8080' : 'https://' + ipAddress + ':8443';
        public static var gdprUrl:String = baseUrl;
        public static var controlUrl:String = 'ws://' + ipAddress + ':1987';

        // Adjust brand colors
        private static const NAVY:uint = 0x1B2951;
        private static const NAVY_LIGHT:uint = 0x2A3A5C;
        // white at 80% and 60% on top of the navy background
        private static const WHITE_80:uint = 0xD1D4DC;
        private static const WHITE_60:uint = 0xA4A9B9;

        private static var commandExecutor:CommandExecutor;

        // number of pixels in one density independent pixel
        private var scale:Number;

        public function Main() {
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stage.align = StageAlign.TOP_LEFT;
            // Android: density independent pixels, iOS: points (AIR reports more than 400 dpi for 3x screens)
            scale = isIos ? (Capabilities.screenDPI > 400 ? 3 : 2) : Capabilities.screenDPI / 160;

            buildUi();
            stage.addEventListener(Event.RESIZE, function (event:Event):void {
                buildUi();
            });

            commandExecutor = new CommandExecutor(baseUrl);
            trace('[ADJUST][TEST-APP]: Starting Adjust test application session!');
            Adjust.getSdkVersion(function (sdkVersion:String):void {
                AdjustTest.startTestSession(baseUrl, controlUrl, sdkVersion, testCommandCallbackDelegate);
            });
        }

        // -------- User interface -------- //

        private function dp(value:Number):Number {
            return Math.round(value * scale);
        }

        private function buildUi():void {
            var w:Number = stage.stageWidth;
            var h:Number = stage.stageHeight;
            // parts of the screen which are taken by the system bars
            var safeArea:Rectangle = Screen.mainScreen.safeArea;
            var topInset:Number = Math.max(0, safeArea.y);
            var bottomInset:Number = Math.max(0, h - safeArea.bottom);
            var barHeight:Number = topInset + dp(56);
            var padding:Number = dp(24);
            var contentWidth:Number = w - 2 * padding;

            removeChildren();

            // background gradient
            var matrix:Matrix = new Matrix();
            matrix.createGradientBox(w, h, Math.PI / 2);
            graphics.clear();
            graphics.beginGradientFill(GradientType.LINEAR, [NAVY, NAVY_LIGHT], [1, 1], [0, 255], matrix);
            graphics.drawRect(0, 0, w, h);
            graphics.endFill();

            // app bar
            graphics.beginFill(NAVY);
            graphics.drawRect(0, 0, w, barHeight);
            graphics.endFill();
            var barTitle:TextField = createText("Adjust Test App", 20, 0xFFFFFF, true, TextFormatAlign.CENTER, w);
            barTitle.y = topInset + (dp(56) - barTitle.height) / 2;
            addChild(barTitle);

            // icon
            var icon:Sprite = new Sprite();
            icon.graphics.beginFill(0xFFFFFF, 0.1);
            icon.graphics.drawRoundRect(0, 0, dp(80), dp(80), dp(32), dp(32));
            icon.graphics.endFill();
            icon.graphics.beginFill(0xFFFFFF);
            icon.graphics.drawRect(dp(35), dp(20), dp(10), dp(16));
            icon.graphics.moveTo(dp(35), dp(36));
            icon.graphics.lineTo(dp(22), dp(60));
            icon.graphics.lineTo(dp(58), dp(60));
            icon.graphics.lineTo(dp(45), dp(36));
            icon.graphics.endFill();
            icon.x = (w - dp(80)) / 2;

            // title and description
            var title:TextField = createText("Test Session", 28, 0xFFFFFF, true, TextFormatAlign.CENTER, contentWidth);
            var description:TextField = createText("The test session starts by itself\nwhen this app is launched", 16, WHITE_80, false, TextFormatAlign.CENTER, contentWidth);

            // connection info
            var info:Sprite = new Sprite();
            var infoTitle:TextField = createText("Connection Info", 14, WHITE_80, true, TextFormatAlign.LEFT, contentWidth - dp(32));
            infoTitle.x = dp(16);
            infoTitle.y = dp(16);
            info.addChild(infoTitle);
            var rowY:Number = infoTitle.y + infoTitle.height + dp(8);
            rowY = addInfoRow(info, "Platform:", isIos ? "iOS" : "Android", rowY, contentWidth);
            rowY = addInfoRow(info, "Test URL:", baseUrl, rowY, contentWidth);
            rowY = addInfoRow(info, "Control URL:", controlUrl, rowY, contentWidth);
            var infoHeight:Number = rowY + dp(12);
            info.graphics.lineStyle(dp(1), 0xFFFFFF, 0.2);
            info.graphics.beginFill(0xFFFFFF, 0.1);
            info.graphics.drawRoundRect(0, 0, contentWidth, infoHeight, dp(24), dp(24));
            info.graphics.endFill();

            // everything is centered in the space below the app bar
            var total:Number = dp(80) + dp(32) + title.height + dp(8) + description.height + dp(48) + infoHeight;
            var y:Number = barHeight + Math.max(padding, (h - bottomInset - barHeight - total) / 2);
            icon.y = y;
            addChild(icon);
            y += dp(80) + dp(32);
            title.x = padding;
            title.y = y;
            addChild(title);
            y += title.height + dp(8);
            description.x = padding;
            description.y = y;
            addChild(description);
            y += description.height + dp(48);
            info.x = padding;
            info.y = y;
            addChild(info);
        }

        private function createText(text:String, size:Number, color:uint, bold:Boolean, align:String, width:Number, font:String = "_sans"):TextField {
            var format:TextFormat = new TextFormat(font, dp(size), color, bold);
            format.align = align;

            var field:TextField = new TextField();
            field.defaultTextFormat = format;
            field.selectable = false;
            field.mouseEnabled = false;
            field.multiline = true;
            field.wordWrap = true;
            field.width = width;
            field.autoSize = TextFieldAutoSize.LEFT;
            field.text = text;
            return field;
        }

        // Adds a "label: value" row to the connection info box and returns the position below it.
        private function addInfoRow(info:Sprite, label:String, value:String, y:Number, width:Number):Number {
            var labelField:TextField = createText(label, 12, WHITE_60, false, TextFormatAlign.LEFT, dp(84));
            labelField.x = dp(16);
            labelField.y = y;
            info.addChild(labelField);

            var valueField:TextField = createText(value, 12, WHITE_80, false, TextFormatAlign.LEFT, width - dp(84) - dp(32), "_typewriter");
            valueField.x = dp(16) + dp(84);
            valueField.y = y;
            info.addChild(valueField);

            return y + Math.max(labelField.height, valueField.height) + dp(4);
        }

        private static function testCommandCallbackDelegate(json:String):void {
            var data:Object = JSON.parse(json);
            var className:String = data.className;
            var functionName:String = data.functionName;
            var params:Object = data.params;
            var order:int = parseInt(data.order);

            trace('[ADJUST][TEST-APP]: Test command callback invoked!');
            trace('[ADJUST][TEST-APP]: className: ' + className);
            trace('[ADJUST][TEST-APP]: functionName: ' + functionName);
            trace('[ADJUST][TEST-APP]: params: ' + params);
            trace('[ADJUST][TEST-APP]: order: ' + order);

            commandExecutor.scheduleCommand(className, functionName, params, order);
        }
    }
}
