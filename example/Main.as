package {
    import com.adjust.sdk.Adjust;
    import com.adjust.sdk.AdjustConfig;
    import com.adjust.sdk.AdjustEvent;
    import com.adjust.sdk.AdjustEventSuccess;
    import com.adjust.sdk.AdjustEventFailure;
    import com.adjust.sdk.AdjustSessionSuccess;
    import com.adjust.sdk.AdjustSessionFailure;
    import com.adjust.sdk.AdjustAttribution;
    import com.adjust.sdk.AdjustEnvironment;
    import com.adjust.sdk.AdjustLogLevel;

    import flash.display.GradientType;
    import flash.display.Screen;
    import flash.display.Sprite;
    import flash.display.StageAlign;
    import flash.display.StageScaleMode;
    import flash.events.Event;
    import flash.events.MouseEvent;
    import flash.geom.Matrix;
    import flash.geom.Rectangle;
    import flash.system.Capabilities;
    import flash.text.TextField;
    import flash.text.TextFieldAutoSize;
    import flash.text.TextFormat;
    import flash.text.TextFormatAlign;
    import flash.utils.Dictionary;

    public class Main extends Sprite {
        // Adjust brand colors
        private static const NAVY:uint = 0x1B2951;
        private static const NAVY_LIGHT:uint = 0x2A3A5C;
        // white at 80% on top of the navy background
        private static const WHITE_80:uint = 0xD1D4DC;

        // number of pixels in one density independent pixel
        private var scale:Number;
        // scrollable part of the screen
        private var content:Sprite;
        private var contentHeight:Number;
        private var alert:Sprite;

        private var toggleSdkField:TextField;
        private var toggleSdkText:String = "Toggle SDK";
        private var toggleOfflineField:TextField;
        private var toggleOfflineText:String = "Enable Offline Mode";
        private var isOffline:Boolean = false;

        // scrolling state
        private var pressY:Number;
        private var pressContentY:Number;
        private var isDragging:Boolean = false;

        public function Main() {
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stage.align = StageAlign.TOP_LEFT;
            // Android: density independent pixels, iOS: points (AIR reports more than 400 dpi for 3x screens)
            scale = Capabilities.screenDPI / 160;
            if (Capabilities.version.indexOf("IOS") == 0) {
                scale = Capabilities.screenDPI > 400 ? 3 : 2;
            }

            buildUi();
            stage.addEventListener(Event.RESIZE, function (event:Event):void {
                buildUi();
            });
            stage.addEventListener(MouseEvent.MOUSE_DOWN, onPress);

            // -------- Adjust Configuration -------- //
            var adjustConfig:AdjustConfig = new AdjustConfig("2fm9gkqubvpc", AdjustEnvironment.SANDBOX);
            adjustConfig.setLogLevel(AdjustLogLevel.VERBOSE);

            adjustConfig.setAttributionCallback(function (attribution:AdjustAttribution): void {
                var message:String = "Tracker token = " + attribution.getTrackerToken() + "\n" +
                                     "Tracker name = " + attribution.getTrackerName() + "\n" +
                                     "Campaign = " + attribution.getCampaign() + "\n" +
                                     "Network = " + attribution.getNetwork() + "\n" +
                                     "Creative = " + attribution.getCreative() + "\n" +
                                     "Adgroup = " + attribution.getAdgroup() + "\n" +
                                     "Click label = " + attribution.getClickLabel() + "\n" +
                                     "Cost type = " + attribution.getCostType() + "\n" +
                                     "Cost amount = " + (isNaN(attribution.getCostAmount()) ? "NaN" : attribution.getCostAmount().toString()) + "\n" +
                                     "Cost currency = " + attribution.getCostCurrency() + "\n" +
                                     "FB install referrer = " + attribution.getFbInstallReferrer();
                showCustomAlert(message, "Attribution Callback");
            });
            adjustConfig.setEventSuccessCallback(function (eventSuccess:AdjustEventSuccess):void {
                var message:String = "Event tracking succeeded\n" +
                                     "Message = " + eventSuccess.getMessage() + "\n" +
                                     "Timestamp = " + eventSuccess.getTimestamp() + "\n" +
                                     "Adid = " + eventSuccess.getAdid() + "\n" +
                                     "Event Token = " + eventSuccess.getEventToken() + "\n" +
                                     "Callback Id = " + eventSuccess.getCallbackId() + "\n" +
                                     "Json Response = " + eventSuccess.getJsonResponse();
                showCustomAlert(message, "Event Success Callback");
            });
            adjustConfig.setEventFailureCallback(function (eventFailure:AdjustEventFailure):void {
                var message:String = "Event tracking failed\n" +
                                     "Message = " + eventFailure.getMessage() + "\n" +
                                     "Timestamp = " + eventFailure.getTimestamp() + "\n" +
                                     "Adid = " + eventFailure.getAdid() + "\n" +
                                     "Event Token = " + eventFailure.getEventToken() + "\n" +
                                     "Callback Id = " + eventFailure.getCallbackId() + "\n" +
                                     "Will Retry = " + eventFailure.getWillRetry().toString() + "\n" +
                                     "Json Response = " + eventFailure.getJsonResponse();
                showCustomAlert(message, "Event Failure Callback");
            });
            adjustConfig.setSessionSuccessCallback(function (sessionSuccess:AdjustSessionSuccess): void {
                var message:String = "Session tracking succeeded\n" +
                                     "Message = " + sessionSuccess.getMessage() + "\n" +
                                     "Timestamp = " + sessionSuccess.getTimestamp() + "\n" +
                                     "Adid = " + sessionSuccess.getAdid() + "\n" +
                                     "Json Response = " + sessionSuccess.getJsonResponse();
                showCustomAlert(message, "Session Success Callback");
            });
            adjustConfig.setSessionFailureCallback(function (sessionFailure:AdjustSessionFailure):void {
                var message:String = "Session tracking failed\n" +
                                     "Message = " + sessionFailure.getMessage() + "\n" +
                                     "Timestamp = " + sessionFailure.getTimestamp() + "\n" +
                                     "Adid = " + sessionFailure.getAdid() + "\n" +
                                     "Will Retry = " + sessionFailure.getWillRetry().toString() + "\n" +
                                     "Json Response = " + sessionFailure.getJsonResponse();
                showCustomAlert(message, "Session Failure Callback");
            });
            adjustConfig.setDeferredDeeplinkCallback(function (deeplink:String):void {
                var message:String = "Received deferred deep link\n" +
                                     "Deep link = " + deeplink;
                showCustomAlert(message, "Deferred Deeplink Callback");
            });
            adjustConfig.setSkanUpdatedCallback(function (skanUpdatedData:Dictionary):void {
                var message:String = "SKAN values updated\n" +
                                     "Conversion value = " + skanUpdatedData["conversionValue"].toString() + "\n" +
                                     "Coarse value = " + skanUpdatedData["coarseValue"] + "\n" +
                                     "Lock window = " + skanUpdatedData["lockWindow"].toString() + "\n" +
                                     "Error = " + skanUpdatedData["error"];
                showCustomAlert(message, "SKAN Updated Callback");
            });

            Adjust.addGlobalCallbackParameter("scpk1", "scpv1");
            Adjust.addGlobalCallbackParameter("scpk2", "scpv2");

            Adjust.addGlobalPartnerParameter("sppk1", "sppv1");
            Adjust.addGlobalPartnerParameter("sppk2", "sppv2");

            Adjust.removeGlobalCallbackParameter("scpk1");
            Adjust.removeGlobalPartnerParameter("sppk2");

            Adjust.initSdk(adjustConfig);

            Adjust.isEnabled(function (isEnabled:Boolean):void {
                setToggleSdkText(isEnabled ? "Disable SDK" : "Enable SDK");
            });
        }

        // -------- Actions -------- //

        private function trackSimpleEvent():void {
            var adjustEvent:AdjustEvent = new AdjustEvent("g3mfiw");

            Adjust.trackEvent(adjustEvent);
        }

        private function trackRevenueEvent():void {
            var adjustEvent:AdjustEvent = new AdjustEvent("a4fd35");
            adjustEvent.setRevenue(0.01, "EUR");

            Adjust.trackEvent(adjustEvent);
        }

        private function trackCallbackEvent():void {
            var adjustEvent:AdjustEvent = new AdjustEvent("34vgg9");

            adjustEvent.addCallbackParameter("foo", "bar");
            adjustEvent.addCallbackParameter("a", "b");
            adjustEvent.addCallbackParameter("foo", "c");

            Adjust.trackEvent(adjustEvent);
        }

        private function trackPartnerEvent():void {
            var adjustEvent:AdjustEvent = new AdjustEvent("w788qs");

            adjustEvent.addPartnerParameter("foo", "bar");
            adjustEvent.addPartnerParameter("x", "y");
            adjustEvent.addPartnerParameter("foo", "z");

            Adjust.trackEvent(adjustEvent);
        }

        private function getGoogleAdId():void {
            Adjust.getGoogleAdId(function (googleAdId:String):void {
                showCustomAlert("Received Google Advertising Id:\n" + googleAdId, "Google Advertising ID");
            });
        }

        private function getAdjustIdentifier():void {
            Adjust.getAdid(function (adid:String):void {
                showCustomAlert("Received Adjust identifier:\n" + adid, "Adjust Identifier");
            });
        }

        private function getIdfa():void {
            Adjust.getIdfa(function (idfa:String):void {
                showCustomAlert("Received IDFA:\n" + idfa, "IDFA");
            });
        }

        private function getAttribution():void {
            Adjust.getAttribution(function (attribution:AdjustAttribution):void {
                var message:String = "Tracker token: " + attribution.getTrackerToken() + "\n" +
                                     "Tracker name: " + attribution.getTrackerName() + "\n" +
                                     "Campaign: " + attribution.getCampaign() + "\n" +
                                     "Network: " + attribution.getNetwork() + "\n" +
                                     "Creative: " + attribution.getCreative() + "\n" +
                                     "Adgroup: " + attribution.getAdgroup() + "\n" +
                                     "Click label: " + attribution.getClickLabel() + "\n" +
                                     "Cost type: " + attribution.getCostType() + "\n" +
                                     "Cost amount: " + (isNaN(attribution.getCostAmount()) ? "NaN" : attribution.getCostAmount().toString()) + "\n" +
                                     "Cost currency: " + attribution.getCostCurrency() + "\n" +
                                     "FB install referrer: " + attribution.getFbInstallReferrer();
                showCustomAlert(message, "Attribution");
            });
        }

        private function toggleSdk():void {
            Adjust.isEnabled(function (isEnabled:Boolean):void {
                if (isEnabled) {
                    Adjust.disable();
                    setToggleSdkText("Enable SDK");
                    showCustomAlert("Adjust SDK has been disabled", "SDK State");
                } else {
                    Adjust.enable();
                    setToggleSdkText("Disable SDK");
                    showCustomAlert("Adjust SDK has been enabled", "SDK State");
                }
            });
        }

        private function checkIfSdkEnabled():void {
            Adjust.isEnabled(function (isEnabled:Boolean):void {
                showCustomAlert("Adjust is enabled = " + isEnabled, "SDK Enabled?");
            });
        }

        private function toggleOfflineMode():void {
            if (isOffline) {
                Adjust.switchBackToOnlineMode();
            } else {
                Adjust.switchToOfflineMode();
            }
            isOffline = !isOffline;
            toggleOfflineText = isOffline ? "Disable Offline Mode" : "Enable Offline Mode";
            toggleOfflineField.text = toggleOfflineText;
        }

        private function setToggleSdkText(text:String):void {
            toggleSdkText = text;
            toggleSdkField.text = text;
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
            var padding:Number = dp(20);

            removeChildren();
            alert = null;

            // background gradient
            var matrix:Matrix = new Matrix();
            matrix.createGradientBox(w, h, Math.PI / 2);
            graphics.clear();
            graphics.beginGradientFill(GradientType.LINEAR, [NAVY, NAVY_LIGHT], [1, 1], [0, 255], matrix);
            graphics.drawRect(0, 0, w, h);
            graphics.endFill();

            content = new Sprite();
            addChild(content);

            // header: icon, title and description
            var y:Number = barHeight + padding;
            var icon:Sprite = new Sprite();
            icon.graphics.beginFill(0xFFFFFF, 0.1);
            icon.graphics.drawRoundRect(0, 0, dp(80), dp(80), dp(32), dp(32));
            icon.graphics.endFill();
            icon.graphics.beginFill(0xFFFFFF);
            icon.graphics.drawRect(dp(24), dp(42), dp(8), dp(16));
            icon.graphics.drawRect(dp(36), dp(30), dp(8), dp(28));
            icon.graphics.drawRect(dp(48), dp(22), dp(8), dp(36));
            icon.graphics.endFill();
            icon.x = (w - dp(80)) / 2;
            icon.y = y;
            content.addChild(icon);
            y += dp(80) + dp(16);
            y = addText("Adjust SDK Demo", 28, 0xFFFFFF, true, TextFormatAlign.CENTER, y) + dp(8);
            y = addText("Explore the full functionality of the Adjust SDK\nwith this example application", 16, WHITE_80, false, TextFormatAlign.CENTER, y) + dp(32);

            // event tracking section
            y = addText("Event Tracking", 20, 0xFFFFFF, true, TextFormatAlign.LEFT, y) + dp(16);
            addButton("Track Simple Event", y, trackSimpleEvent);
            y += dp(56) + dp(12);
            addButton("Track Revenue Event", y, trackRevenueEvent);
            y += dp(56) + dp(12);
            addButton("Track Callback Event", y, trackCallbackEvent);
            y += dp(56) + dp(12);
            addButton("Track Partner Event", y, trackPartnerEvent);
            y += dp(56) + dp(32);

            // device information section
            y = addText("Device Information", 20, 0xFFFFFF, true, TextFormatAlign.LEFT, y) + dp(16);
            addButton("Get Google AdId", y, getGoogleAdId);
            y += dp(56) + dp(12);
            addButton("Get Adjust Identifier", y, getAdjustIdentifier);
            y += dp(56) + dp(12);
            addButton("Get IDFA", y, getIdfa);
            y += dp(56) + dp(12);
            addButton("Get Attribution", y, getAttribution);
            y += dp(56) + dp(32);

            // SDK control section
            y = addText("SDK Control", 20, 0xFFFFFF, true, TextFormatAlign.LEFT, y) + dp(16);
            toggleSdkField = addButton(toggleSdkText, y, toggleSdk);
            y += dp(56) + dp(12);
            addButton("Is Enabled?", y, checkIfSdkEnabled);
            y += dp(56) + dp(12);
            toggleOfflineField = addButton(toggleOfflineText, y, toggleOfflineMode);
            y += dp(56) + padding;
            contentHeight = y + bottomInset;

            // app bar stays on top of the scrolled content
            var bar:Sprite = new Sprite();
            bar.graphics.beginFill(NAVY);
            bar.graphics.drawRect(0, 0, w, barHeight);
            bar.graphics.endFill();
            var title:TextField = createText("Adjust Example", 20, 0xFFFFFF, true, TextFormatAlign.CENTER, w);
            title.y = topInset + (dp(56) - title.height) / 2;
            bar.addChild(title);
            addChild(bar);
        }

        private function createText(text:String, size:Number, color:uint, bold:Boolean, align:String, width:Number):TextField {
            var format:TextFormat = new TextFormat("_sans", dp(size), color, bold);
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

        // Adds text to the scrollable content and returns the position below it.
        private function addText(text:String, size:Number, color:uint, bold:Boolean, align:String, y:Number):Number {
            var field:TextField = createText(text, size, color, bold, align, stage.stageWidth - dp(40));
            field.x = dp(20);
            field.y = y;
            content.addChild(field);
            return y + field.height;
        }

        private function addButton(text:String, y:Number, action:Function):TextField {
            var w:Number = stage.stageWidth - dp(40);
            var h:Number = dp(56);

            var button:Sprite = new Sprite();
            button.graphics.beginFill(0x000000, 0.25);
            button.graphics.drawRoundRect(0, dp(3), w, h, h, h);
            button.graphics.endFill();
            button.graphics.beginFill(0xFFFFFF);
            button.graphics.drawRoundRect(0, 0, w, h, h, h);
            button.graphics.endFill();
            button.x = dp(20);
            button.y = y;

            var field:TextField = createText(text, 16, NAVY, true, TextFormatAlign.CENTER, w);
            field.y = (h - field.height) / 2;
            button.addChild(field);

            button.addEventListener(MouseEvent.CLICK, function (event:MouseEvent):void {
                // a tap which ended a scroll is not a tap on the button
                if (!isDragging) {
                    action();
                }
            });
            content.addChild(button);
            return field;
        }

        private function onPress(event:MouseEvent):void {
            isDragging = false;
            if (alert != null) {
                return;
            }
            pressY = event.stageY;
            pressContentY = content.y;
            stage.addEventListener(MouseEvent.MOUSE_MOVE, onDrag);
            stage.addEventListener(MouseEvent.MOUSE_UP, onRelease);
        }

        private function onDrag(event:MouseEvent):void {
            var delta:Number = event.stageY - pressY;
            if (!isDragging && Math.abs(delta) > dp(8)) {
                isDragging = true;
            }
            if (isDragging) {
                var minY:Number = Math.min(0, stage.stageHeight - contentHeight);
                content.y = Math.max(minY, Math.min(0, pressContentY + delta));
            }
        }

        private function onRelease(event:MouseEvent):void {
            stage.removeEventListener(MouseEvent.MOUSE_MOVE, onDrag);
            stage.removeEventListener(MouseEvent.MOUSE_UP, onRelease);
        }

        private function showCustomAlert(message:String, title:String = "Alert"):void {
            trace("[AdjustExample]: " + title + " - " + message);
            closeAlert();

            var w:Number = stage.stageWidth;
            var h:Number = stage.stageHeight;
            var boxWidth:Number = w - dp(64);
            var textWidth:Number = boxWidth - dp(48);

            var titleField:TextField = createText(title, 20, NAVY, true, TextFormatAlign.LEFT, textWidth);
            var messageField:TextField = createText(message, 14, 0x333333, false, TextFormatAlign.LEFT, textWidth);
            var okField:TextField = createText("OK", 14, NAVY, true, TextFormatAlign.RIGHT, textWidth);
            var boxHeight:Number = dp(24) + titleField.height + dp(16) + messageField.height + dp(24) + okField.height + dp(16);

            var box:Sprite = new Sprite();
            box.graphics.beginFill(0xFFFFFF);
            box.graphics.drawRoundRect(0, 0, boxWidth, boxHeight, dp(32), dp(32));
            box.graphics.endFill();
            box.x = dp(32);
            box.y = Math.max(dp(16), (h - boxHeight) / 2);

            titleField.x = messageField.x = okField.x = dp(24);
            titleField.y = dp(24);
            messageField.y = titleField.y + titleField.height + dp(16);
            okField.y = messageField.y + messageField.height + dp(24);
            box.addChild(titleField);
            box.addChild(messageField);
            box.addChild(okField);

            // a tap anywhere closes the alert
            alert = new Sprite();
            alert.graphics.beginFill(0x000000, 0.5);
            alert.graphics.drawRect(0, 0, w, h);
            alert.graphics.endFill();
            alert.addChild(box);
            alert.addEventListener(MouseEvent.CLICK, function (event:MouseEvent):void {
                closeAlert();
            });
            addChild(alert);
        }

        private function closeAlert():void {
            if (alert != null) {
                removeChild(alert);
                alert = null;
            }
        }
    }
}
