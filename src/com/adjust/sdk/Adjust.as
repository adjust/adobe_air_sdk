package com.adjust.sdk {
    import flash.events.*;
    import flash.utils.Dictionary;
    import flash.external.ExtensionContext;

    public class Adjust extends EventDispatcher {
        private static var sdkPrefix:String = "adobe_air5.9.0";
        private static var errorMessage:String = "Adjust: SDK not started. Start it manually using the 'initSdk' method";

        private static var extensionContext:ExtensionContext = null;

        private static var attributionCallback:Function;
        private static var eventSuccessCallback:Function;
        private static var eventFailureCallback:Function;
        private static var sessionSuccessCallback:Function;
        private static var sessionFailureCallback:Function;
        private static var deferredDeeplinkCallback:Function;
        private static var remoteTriggerCallback:Function;
        private static var thirdPartySharingSettingsChangedCallback:Function;
        private static var skanUpdatedCallback:Function;

        // callbacks of the getter calls which are waiting for the native response
        private static var getterCallbacks:Dictionary = new Dictionary();

        private static var processAndResolveDeeplinkCallback:Function;
        
        private static var verifyPlayStorePurchaseCallback:Function;
        private static var verifyAndTrackPlayStorePurchaseCallback:Function;

        private static var getAppTrackingAuthorizationStatusCallback:Function;
        private static var requestAppTrackingAuthorizationCallback:Function;
        private static var verifyAppStorePurchaseCallback:Function;
        private static var verifyAndTrackAppStorePurchaseCallback:Function;
        private static var updateSkanConversionValueCallback:Function;

        private static function getExtensionContext():ExtensionContext {
            if (extensionContext != null) {
                return extensionContext;
            }
            return extensionContext = ExtensionContext.createExtensionContext("com.adjust.sdk", null);
        }

        // common

        public static function initSdk(adjustConfig:AdjustConfig):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);

            attributionCallback = adjustConfig.getAttributionCallback();
            eventSuccessCallback = adjustConfig.getEventSuccessCallback();
            eventFailureCallback = adjustConfig.getEventFailureCallback();
            sessionSuccessCallback = adjustConfig.getSessionSuccessCallback();
            sessionFailureCallback = adjustConfig.getSessionFailureCallback();
            deferredDeeplinkCallback = adjustConfig.getDeferredDeeplinkCallback();
            remoteTriggerCallback = adjustConfig.getRemoteTriggerCallback();
            thirdPartySharingSettingsChangedCallback = adjustConfig.getThirdPartySharingSettingsChangedCallback();
            skanUpdatedCallback = adjustConfig.getSkanUpdatedCallback();

            getExtensionContext().call("initSdk",
                // common
                adjustConfig.getAppToken(), // [0]
                adjustConfig.getEnvironment(), // [1]
                adjustConfig.getLogLevel(),  // [2]
                sdkPrefix, // [3]
                adjustConfig.getDefaultTracker(), // [4]
                adjustConfig.getExternalDeviceId(), // [5]
                adjustConfig.getIsCoppaComplianceEnabled(), // [6]
                adjustConfig.getIsSendingInBackgroundEnabled(), // [7]
                adjustConfig.getIsDeferredDeeplinkOpeningEnabled(), // [8]
                adjustConfig.getIsCostDataInAttributionEnabled(), // [9]
                adjustConfig.getIsDeviceIdsReadingOnceEnabled(), // [10]
                adjustConfig.getAttributionCallback() != null, // [11]
                adjustConfig.getEventSuccessCallback() != null, // [12]
                adjustConfig.getEventFailureCallback() != null, // [13]
                adjustConfig.getSessionSuccessCallback() != null, // [14]
                adjustConfig.getSessionFailureCallback() != null, // [15]
                adjustConfig.getDeferredDeeplinkCallback() != null, // [16]
                adjustConfig.getEventDedupliactionIdsMaxSize() > -1 ?
                    adjustConfig.getEventDedupliactionIdsMaxSize() : null, // [17]
                adjustConfig.getUrlStrategyDomains(), // [18]
                adjustConfig.getUseSubdomains(), // [19]
                adjustConfig.getIsDataResidency(), // [20]
                // android only
                adjustConfig.getFbAppId(), // [21]
                adjustConfig.getProcessName(), // [22]
                adjustConfig.getPreinstallFilePath(), // [23]
                adjustConfig.getIsPreinstallTrackingEnabled(), // [24]
                adjustConfig.getIsPlayStoreKidsComplianceEnabled(), // [25]
                // ios only
                adjustConfig.getIsLinkMeEnabled(), // [26]
                adjustConfig.getIsAdServicesEnabled(), // [27]
                adjustConfig.getIsIdfaReadingEnabled(), // [28]
                adjustConfig.getIsIdfvReadingEnabled(), // [29]
                adjustConfig.getIsSkanAttributionEnabled(), // [30]
                adjustConfig.getAttConsentWaitingInterval() > -1 ?
                    adjustConfig.getAttConsentWaitingInterval() : null, // [31]
                adjustConfig.getSkanUpdatedCallback() != null, // [32]
                // common
                adjustConfig.getIsFirstSessionDelayEnabled(), // [33]
                adjustConfig.getStoreInfo() != null ? adjustConfig.getStoreInfo().getStoreName() : null, // [34]
                adjustConfig.getStoreInfo() != null ? adjustConfig.getStoreInfo().getStoreAppId() : null, // [35]
                adjustConfig.getIsDeviceIdsReadingEnabled(), // [36]
                adjustConfig.getIsFbIdReadingEnabled(), // [37]
                adjustConfig.getRemoteTriggerCallback() != null, // [38]
                adjustConfig.getThirdPartySharingSettingsChangedCallback() != null, // [39]
                // android only
                adjustConfig.getIsAppSetIdReadingEnabled(), // [40]
                adjustConfig.getIsGoogleAdIdReadingEnabled(), // [41]
                adjustConfig.getIsAndroidIdReadingEnabled(), // [42]
                adjustConfig.getIsFireAdIdReadingEnabled(), // [43]
                adjustConfig.getIsDeviceIdsFromPluginsReadingEnabled(), // [44]
                // ios only
                adjustConfig.getIsAppTrackingTransparencyUsageEnabled()); // [45]
        }

        public static function enable():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("enable");
        }

        public static function disable():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("disable");
        }

        public static function switchToOfflineMode():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("switchToOfflineMode");
        }

        public static function switchBackToOnlineMode():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("switchBackToOnlineMode");
        }

        public static function trackEvent(adjustEvent:AdjustEvent):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("trackEvent",
                // common
                adjustEvent.getEventToken(), // [0]
                adjustEvent.getRevenue(), // [1]
                adjustEvent.getCurrency(), // [2]
                adjustEvent.getCallbackId(), // [3]
                adjustEvent.getDeduplicationId(), // [4]
                adjustEvent.getProductId(), // [5]
                adjustEvent.getCallbackParameters(), // [6]
                adjustEvent.getPartnerParameters(), // [7]
                // ios only
                adjustEvent.getTransactionId(), // [8]
                // android only
                adjustEvent.getPurchaseToken()); // [9]
        }

        public static function trackAdRevenue(adjustAdRevenue:AdjustAdRevenue):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("trackAdRevenue",
                adjustAdRevenue.getSource(), // [0]
                adjustAdRevenue.getRevenue(), // [1]
                adjustAdRevenue.getCurrency(), // [2]
                adjustAdRevenue.getAdImpressionsCount(), // [3]
                adjustAdRevenue.getAdRevenueNetwork(), // [4]
                adjustAdRevenue.getAdRevenueUnit(), // [5]
                adjustAdRevenue.getAdRevenuePlacement(), // [6]
                adjustAdRevenue.getCallbackParameters(), // [7]
                adjustAdRevenue.getPartnerParameters()); // [8]
        }

        public static function trackThirdPartySharing(adjustThirdPartySharing:AdjustThirdPartySharing):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("trackThirdPartySharing",
                adjustThirdPartySharing.getIsEnabled(), // [0]
                adjustThirdPartySharing.getGranularOptions(), // [1]
                adjustThirdPartySharing.getPartnerSharingSettings()); // [2]
        }

        public static function trackMeasurementConsent(measurementConsent:Boolean):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("trackMeasurementConsent", measurementConsent);
        }

        public static function processDeeplink(adjustDeeplink:AdjustDeeplink):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("processDeeplink",
                adjustDeeplink.getDeeplink(), // [0]
                adjustDeeplink.getReferrer()); // [1]
        }

        public static function processAndResolveDeeplink(
            adjustDeeplink:AdjustDeeplink,
            callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            processAndResolveDeeplinkCallback = callback;
            getExtensionContext().call("processAndResolveDeeplink",
                adjustDeeplink.getDeeplink(), // [0]
                adjustDeeplink.getReferrer()); // [1]
        }

        public static function setPushToken(pushToken:String):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("setPushToken", pushToken);
        }

        public static function gdprForgetMe():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("gdprForgetMe");
        }

        public static function addGlobalCallbackParameter(key:String, value:String):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("addGlobalCallbackParameter", key, value);
        }

        public static function removeGlobalCallbackParameter(key:String):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("removeGlobalCallbackParameter", key);
        }

        public static function removeGlobalCallbackParameters():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("removeGlobalCallbackParameters");
        }

        public static function addGlobalPartnerParameter(key:String, value:String):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("addGlobalPartnerParameter", key, value);
        }

        public static function removeGlobalPartnerParameter(key:String):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("removeGlobalPartnerParameter", key);
        }

        public static function removeGlobalPartnerParameters():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("removeGlobalPartnerParameters");
        }

        public static function isEnabled(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_isEnabled", callback);
            getExtensionContext().call("isEnabled");
        }

        public static function getAdid(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getAdid", callback);
            getExtensionContext().call("getAdid");
        }

        public static function getAttribution(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getAttribution", callback);
            getExtensionContext().call("getAttribution");
        }

        public static function getSdkVersion(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getSdkVersion", callback);
            getExtensionContext().call("getSdkVersion");
        }

        public static function getLastDeeplink(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getLastDeeplink", callback);
            getExtensionContext().call("getLastDeeplink");
        }

        public static function getAdidWithTimeout(timeoutMs:int, callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getAdidWithTimeout", callback);
            getExtensionContext().call("getAdidWithTimeout", timeoutMs);
        }

        public static function getAttributionWithTimeout(timeoutMs:int, callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getAttributionWithTimeout", callback);
            getExtensionContext().call("getAttributionWithTimeout", timeoutMs);
        }

        public static function getThirdPartySharingSettingsWithTimeout(timeoutMs:int, callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getThirdPartySharingSettingsWithTimeout", callback);
            getExtensionContext().call("getThirdPartySharingSettingsWithTimeout", timeoutMs);
        }

        public static function endFirstSessionDelay():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("endFirstSessionDelay");
        }

        public static function enableCoppaComplianceInDelay():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("enableCoppaComplianceInDelay");
        }

        public static function disableCoppaComplianceInDelay():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("disableCoppaComplianceInDelay");
        }

        public static function setExternalDeviceIdInDelay(externalDeviceId:String):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("setExternalDeviceIdInDelay", externalDeviceId);
        }

        public static function setExternalUserId(externalUserId:String):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("setExternalUserId", externalUserId);
        }

        public static function getExternalUserId(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getExternalUserId", callback);
            getExtensionContext().call("getExternalUserId");
        }

        public static function removeExternalUserId():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("removeExternalUserId");
        }

        // ios only

        public static function trackAppStoreSubscription(adjustAppStoreSubscription:AdjustAppStoreSubscription):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("trackAppStoreSubscription",
                adjustAppStoreSubscription.getPrice(), // [0]
                adjustAppStoreSubscription.getCurrency(), // [1]
                adjustAppStoreSubscription.getTransactionId(), // [2]
                adjustAppStoreSubscription.getTransactionDate(), // [3]
                adjustAppStoreSubscription.getSalesRegion(), // [4]
                adjustAppStoreSubscription.getCallbackParameters(), // [5]
                adjustAppStoreSubscription.getPartnerParameters()); // [6]
        }

        public static function verifyAppStorePurchase(
            adjustAppStorePurchase:AdjustAppStorePurchase,
            callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            verifyAppStorePurchaseCallback = callback;
            getExtensionContext().call("verifyAppStorePurchase",
                adjustAppStorePurchase.getProductId(), // [0]
                adjustAppStorePurchase.getTransactionId()); // [1]
        }

        public static function verifyAndTrackAppStorePurchase(
            adjustEvent:AdjustEvent,
            callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            verifyAndTrackAppStorePurchaseCallback = callback;
            getExtensionContext().call("verifyAndTrackAppStorePurchase",
                // common
                adjustEvent.getEventToken(), // [0]
                adjustEvent.getRevenue(), // [1]
                adjustEvent.getCurrency(), // [2]
                adjustEvent.getCallbackId(), // [3]
                adjustEvent.getDeduplicationId(), // [4]
                adjustEvent.getProductId(), // [5]
                adjustEvent.getCallbackParameters(), // [6]
                adjustEvent.getPartnerParameters(), // [7]
                // ios only
                adjustEvent.getTransactionId(), // [8]
                // android only
                adjustEvent.getPurchaseToken()); // [9]
        }

        public static function getIdfa(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getIdfa", callback);
            getExtensionContext().call("getIdfa");
        }

        public static function getIdfv(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getIdfv", callback);
            getExtensionContext().call("getIdfv");
        }

        public static function getAppTrackingAuthorizationStatus(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            getAppTrackingAuthorizationStatusCallback = callback;
            getExtensionContext().call("getAppTrackingAuthorizationStatus");
        }

        public static function requestAppTrackingAuthorization(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            requestAppTrackingAuthorizationCallback = callback;
            getExtensionContext().call("requestAppTrackingAuthorization");
        }

        public static function updateSkanConversionValue(
            conversionValue:int,
            coarseValue:String,
            lockWindow:Boolean,
            callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            updateSkanConversionValueCallback = callback;
            getExtensionContext().call("updateSkanConversionValue", conversionValue, coarseValue, lockWindow);
        }

        // android only

        public static function trackPlayStoreSubscription(adjustPlayStoreSubscription:AdjustPlayStoreSubscription):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("trackPlayStoreSubscription",
                adjustPlayStoreSubscription.getPrice(), // [0]
                adjustPlayStoreSubscription.getCurrency(), // [1]
                adjustPlayStoreSubscription.getSku(), // [2]
                adjustPlayStoreSubscription.getOrderId(), // [3]
                adjustPlayStoreSubscription.getSignature(), // [4]
                adjustPlayStoreSubscription.getPurchaseToken(), // [5]
                adjustPlayStoreSubscription.getPurchaseTime(), // [6]
                adjustPlayStoreSubscription.getCallbackParameters(), // [7]
                adjustPlayStoreSubscription.getPartnerParameters()); // [8]
        }

        public static function verifyPlayStorePurchase(
            adjustPlayStorePurchase:AdjustPlayStorePurchase,
            callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            verifyPlayStorePurchaseCallback = callback;
            getExtensionContext().call("verifyPlayStorePurchase",
                adjustPlayStorePurchase.getProductId(), // [0]
                adjustPlayStorePurchase.getPurchaseToken()); // [1]
        }

        public static function verifyAndTrackPlayStorePurchase(
            adjustEvent:AdjustEvent,
            callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            verifyAndTrackPlayStorePurchaseCallback = callback;
            getExtensionContext().call("verifyAndTrackPlayStorePurchase",
                // common
                adjustEvent.getEventToken(), // [0]
                adjustEvent.getRevenue(), // [1]
                adjustEvent.getCurrency(), // [2]
                adjustEvent.getCallbackId(), // [3]
                adjustEvent.getDeduplicationId(), // [4]
                adjustEvent.getProductId(), // [5]
                adjustEvent.getCallbackParameters(), // [6]
                adjustEvent.getPartnerParameters(), // [7]
                // ios only
                adjustEvent.getTransactionId(), // [8]
                // android only
                adjustEvent.getPurchaseToken()); // [9]
        }

        public static function getGoogleAdId(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getGoogleAdId", callback);
            getExtensionContext().call("getGoogleAdId");
        }

        public static function getAmazonAdId(callback:Function):void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().addEventListener(StatusEvent.STATUS, extensionResponseDelegate);
            addGetterCallback("adjust_getAmazonAdId", callback);
            getExtensionContext().call("getAmazonAdId");
        }

        public static function enablePlayStoreKidsComplianceInDelay():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("enablePlayStoreKidsComplianceInDelay");
        }

        public static function disablePlayStoreKidsComplianceInDelay():void {
            if (!getExtensionContext()) {
                trace(errorMessage);
                return;
            }

            getExtensionContext().call("disablePlayStoreKidsComplianceInDelay");
        }

        // testing only

        public static function onResume():void {
            getExtensionContext().call("onResume");
        }

        public static function onPause():void {
            getExtensionContext().call("onPause");
        }

        public static function setTestOptions(testOptions:AdjustTestOptions):void {
            getExtensionContext().call("setTestOptions", 
                testOptions.testUrlOverwrite, // [0]
                testOptions.extraPath, // [1]
                testOptions.timerIntervalInMilliseconds, // [2]
                testOptions.timerStartInMilliseconds, // [3]
                testOptions.sessionIntervalInMilliseconds, // [4]
                testOptions.subsessionIntervalInMilliseconds, // [5]
                testOptions.attStatus, // [6]
                testOptions.idfa, // [7]
                testOptions.noBackoffWait, // [8]
                testOptions.adServicesFrameworkEnabled, // [9]
                testOptions.teardown, // [10]
                testOptions.deleteState, // [11]
                testOptions.ignoreSystemLifecycleBootstrap); // [12]
        }

        public static function teardown():void {
            getExtensionContext().call("teardown");

            extensionContext = null;
            
            attributionCallback = null;
            eventSuccessCallback = null;
            eventFailureCallback = null;
            sessionSuccessCallback = null;
            sessionFailureCallback = null;
            deferredDeeplinkCallback = null;
            remoteTriggerCallback = null;
            thirdPartySharingSettingsChangedCallback = null;
            skanUpdatedCallback = null;
            getterCallbacks = new Dictionary();

            processAndResolveDeeplinkCallback = null;
        
            verifyPlayStorePurchaseCallback = null;
            verifyAndTrackPlayStorePurchaseCallback = null;

            getAppTrackingAuthorizationStatusCallback = null;
            requestAppTrackingAuthorizationCallback = null;
            verifyAppStorePurchaseCallback = null;
            verifyAndTrackAppStorePurchaseCallback = null;
            updateSkanConversionValueCallback = null;
        }

        // private and helper methods

        private static function addGetterCallback(name:String, callback:Function):void {
            if (getterCallbacks[name] == null) {
                getterCallbacks[name] = new Array();
            }
            getterCallbacks[name].push(callback);
        }

        private static function callGetterCallback(name:String, value:*):void {
            var callbacks:Array = getterCallbacks[name];
            if (callbacks == null || callbacks.length == 0) {
                return;
            }
            var callback:Function = callbacks.shift();
            if (callback != null) {
                callback(value);
            }
        }

        private static function extensionResponseDelegate(statusEvent:StatusEvent):void {
            if (statusEvent.code == "adjust_attributionCallback") {
                var attribution:AdjustAttribution = getAttributionFromResponse(statusEvent.level);
                attributionCallback(attribution);
            } else if (statusEvent.code == "adjust_eventSuccessCallback") {
                var eventSuccess:AdjustEventSuccess = getEventSuccessFromResponse(statusEvent.level);
                eventSuccessCallback(eventSuccess);
            } else if (statusEvent.code == "adjust_eventFailureCallback") {
                var eventFailure:AdjustEventFailure = getEventFailFromResponse(statusEvent.level);
                eventFailureCallback(eventFailure);
            } else if (statusEvent.code == "adjust_sessionSuccessCallback") {
                var sessionSuccess:AdjustSessionSuccess = getSessionSuccessFromResponse(statusEvent.level);
                sessionSuccessCallback(sessionSuccess);
            } else if (statusEvent.code == "adjust_sessionFailureCallback") {
                var sessionFailure:AdjustSessionFailure = getSessionFailFromResponse(statusEvent.level);
                sessionFailureCallback(sessionFailure);
            } else if (statusEvent.code == "adjust_deferredDeeplinkCallback") {
                var uri:String = getDeferredDeeplinkFromResponse(statusEvent.level);
                deferredDeeplinkCallback(uri);
            } else if (statusEvent.code == "adjust_isEnabled") {
                var isEnabled:String = statusEvent.level;
                callGetterCallback(statusEvent.code, isEnabled == "true");
            } else if (statusEvent.code == "adjust_getAdid") {
                var adid:String = statusEvent.level;
                callGetterCallback(statusEvent.code, adid);
            } else if (statusEvent.code == "adjust_getAttribution") {
                var getAttribution:AdjustAttribution = getAttributionFromResponse(statusEvent.level);
                callGetterCallback(statusEvent.code, getAttribution);
            } else if (statusEvent.code == "adjust_getSdkVersion") {
                var sdkVersion:String = statusEvent.level;
                callGetterCallback(statusEvent.code, sdkPrefix + "@" + sdkVersion);
            } else if (statusEvent.code == "adjust_getLastDeeplink") {
                var lastDeeplink:String = statusEvent.level;
                if (lastDeeplink == "ADJ__NULL") {
                    lastDeeplink = null;
                }
                callGetterCallback(statusEvent.code, lastDeeplink);
            } else if (statusEvent.code == "adjust_getExternalUserId") {
                var externalUserId:String = statusEvent.level;
                if (externalUserId == "ADJ__NULL") {
                    externalUserId = null;
                }
                callGetterCallback(statusEvent.code, externalUserId);
            } else if (statusEvent.code == "adjust_getGoogleAdId") {
                var googleAdId:String = statusEvent.level;
                if (googleAdId == "ADJ__NULL") {
                    googleAdId = null;
                }
                callGetterCallback(statusEvent.code, googleAdId);
            } else if (statusEvent.code == "adjust_getAmazonAdId") {
                var amazonAdId:String = statusEvent.level;
                if (amazonAdId == "ADJ__NULL") {
                    amazonAdId = null;
                }
                callGetterCallback(statusEvent.code, amazonAdId);
            } else if (statusEvent.code == "adjust_verifyPlayStorePurchase") {
                var purchasePlayStoreVerificationResultVerify:AdjustPurchaseVerificationResult = 
                getPurchaseVerificationResultFromResponse(statusEvent.level);
                verifyPlayStorePurchaseCallback(purchasePlayStoreVerificationResultVerify);
            } else if (statusEvent.code == "adjust_verifyAndTrackPlayStorePurchase") {
                var purchasePlayStoreVerificationResultVerifyAndTrack:AdjustPurchaseVerificationResult = 
                getPurchaseVerificationResultFromResponse(statusEvent.level);
                verifyAndTrackPlayStorePurchaseCallback(purchasePlayStoreVerificationResultVerifyAndTrack);
            } else if (statusEvent.code == "adjust_processAndResolveDeeplink") {
                var resolvedLink:String = statusEvent.level;
                processAndResolveDeeplinkCallback(resolvedLink);
            } else if (statusEvent.code == "adjust_verifyAppStorePurchase") {
                var purchaseAppStoreVerificationResultVerify:AdjustPurchaseVerificationResult = 
                getPurchaseVerificationResultFromResponse(statusEvent.level);
                verifyAppStorePurchaseCallback(purchaseAppStoreVerificationResultVerify);
            } else if (statusEvent.code == "adjust_verifyAndTrackAppStorePurchase") {
                var purchaseAppStoreVerificationResultVerifyAndTrack:AdjustPurchaseVerificationResult = 
                getPurchaseVerificationResultFromResponse(statusEvent.level);
                verifyAndTrackAppStorePurchaseCallback(purchaseAppStoreVerificationResultVerifyAndTrack);
            } else if (statusEvent.code == "adjust_getIdfa") {
                var idfa:String = statusEvent.level;
                if (idfa == "ADJ__NULL") {
                    idfa = null;
                }
                callGetterCallback(statusEvent.code, idfa);
            } else if (statusEvent.code == "adjust_getIdfv") {
                var idfv:String = statusEvent.level;
                if (idfv == "ADJ__NULL") {
                    idfv = null;
                }
                callGetterCallback(statusEvent.code, idfv);
            } else if (statusEvent.code == "adjust_skanUpdatedCallback") {
                var parts:Array = statusEvent.level.split("__");

                var conversionValue:int;
                var coarseValue:String;
                var lockWindow:Boolean;
                var error:String;

                for (var i:int = 0; i < parts.length; i++) {
                    var field:Array = parts[i].split("==");
                    var key:String = field[0];
                    var value:String = field[1];

                    if (key == "conversionValue") {
                        conversionValue = parseInt(value);
                    } else if (key == "coarseValue") {
                        coarseValue = value;
                    } else if (key == "lockWindow") {
                        var tempVal:String = value;
                        lockWindow = tempVal == "true";
                    } else if (key == "error") {
                        error = value;
                    }
                }

                var skanUpdatedData:Dictionary = new Dictionary();
                skanUpdatedData["conversionValue"] = conversionValue;
                skanUpdatedData["coarseValue"] = coarseValue;
                skanUpdatedData["lockWindow"] = lockWindow;
                skanUpdatedData["error"] = error;
                skanUpdatedCallback(skanUpdatedData);
            } else if (statusEvent.code == "adjust_getAppTrackingAuthorizationStatus") {
                var getAuthorizationStatus:int = -1;
                var strAuthorizationStatus:String = statusEvent.level;
                if (strAuthorizationStatus != "ADJ__NULL") {
                    getAuthorizationStatus = parseInt(strAuthorizationStatus);
                }
                getAppTrackingAuthorizationStatusCallback(getAuthorizationStatus);
            } else if (statusEvent.code == "adjust_requestAppTrackingAuthorization") {
                var requestAuthorizationStatus:int = -1;
                strAuthorizationStatus = statusEvent.level;
                if (strAuthorizationStatus != "ADJ__NULL") {
                    requestAuthorizationStatus = parseInt(strAuthorizationStatus);
                }
                requestAppTrackingAuthorizationCallback(requestAuthorizationStatus);
            } else if (statusEvent.code == "adjust_updateSkanConversionValue") {
                error = statusEvent.level;
                if (error == "ADJ__NULL") {
                    error = null;
                }
                updateSkanConversionValueCallback(error);
            } else if (statusEvent.code == "adjust_getAdidWithTimeout") {
                var adidWithTimeout:String = statusEvent.level;
                if (adidWithTimeout == "ADJ__NULL") {
                    adidWithTimeout = null;
                }
                callGetterCallback(statusEvent.code, adidWithTimeout);
            } else if (statusEvent.code == "adjust_getAttributionWithTimeout") {
                var attributionWithTimeout:AdjustAttribution = null;
                if (statusEvent.level != "ADJ__NULL") {
                    attributionWithTimeout = getAttributionFromResponse(statusEvent.level);
                }
                callGetterCallback(statusEvent.code, attributionWithTimeout);
            } else if (statusEvent.code == "adjust_getThirdPartySharingSettingsWithTimeout") {
                var thirdPartySharingSettings:String = statusEvent.level;
                if (thirdPartySharingSettings == "ADJ__NULL") {
                    thirdPartySharingSettings = null;
                }
                callGetterCallback(statusEvent.code, thirdPartySharingSettings);
            } else if (statusEvent.code == "adjust_remoteTriggerCallback") {
                var remoteTrigger:Object = JSON.parse(statusEvent.level);
                remoteTriggerCallback(new AdjustRemoteTrigger(remoteTrigger.label, remoteTrigger.payloadJson));
            } else if (statusEvent.code == "adjust_thirdPartySharingSettingsChangedCallback") {
                var changedThirdPartySharingSettings:String = statusEvent.level;
                if (changedThirdPartySharingSettings == "ADJ__NULL") {
                    changedThirdPartySharingSettings = null;
                }
                thirdPartySharingSettingsChangedCallback(changedThirdPartySharingSettings);
            }
        }

        private static function getEventSuccessFromResponse(response:String):AdjustEventSuccess {
            var adid:String;
            var message:String;
            var timestamp:String;
            var eventToken:String;
            var callbackId:String;
            var jsonResponse:String;
            var parts:Array = response.split("__");

            for (var i:int = 0; i < parts.length; i++) {
                var field:Array = parts[i].split("==");
                var key:String = field[0];
                var value:String = field[1];

                if (key == "message") {
                    message = value;
                } else if (key == "timestamp") {
                    timestamp = value;
                } else if (key == "adid") {
                    adid = value;
                } else if (key == "eventToken") {
                    eventToken = value;
                } else if (key == "callbackId") {
                    callbackId = value;
                } else if (key == "jsonResponse") {
                    jsonResponse = value;
                }
            }

            return new AdjustEventSuccess(message, timestamp, adid, eventToken, callbackId, jsonResponse);
        }

        private static function getEventFailFromResponse(response:String):AdjustEventFailure {
            var adid:String;
            var message:String;
            var timestamp:String;
            var eventToken:String;
            var callbackId:String;
            var willRetry:Boolean;
            var jsonResponse:String;
            var parts:Array = response.split("__");

            for (var i:int = 0; i < parts.length; i++) {
                var field:Array = parts[i].split("==");
                var key:String = field[0];
                var value:String = field[1];

                if (key == "message") {
                    message = value;
                } else if (key == "timestamp") {
                    timestamp = value;
                } else if (key == "adid") {
                    adid = value;
                } else if (key == "eventToken") {
                    eventToken = value;
                } else if (key == "callbackId") {
                    callbackId = value;
                } else if (key == "willRetry") {
                    var tempVal:String = value;
                    willRetry = tempVal == "true";
                } else if (key == "jsonResponse") {
                    jsonResponse = value;
                }
            }

            return new AdjustEventFailure(message, timestamp, adid, eventToken, callbackId, willRetry, jsonResponse);
        }

        private static function getSessionSuccessFromResponse(response:String):AdjustSessionSuccess {
            var adid:String;
            var message:String;
            var timestamp:String;
            var jsonResponse:String;
            var parts:Array = response.split("__");

            for (var i:int = 0; i < parts.length; i++) {
                var field:Array = parts[i].split("==");
                var key:String = field[0];
                var value:String = field[1];

                if (key == "message") {
                    message = value;
                } else if (key == "timestamp") {
                    timestamp = value;
                } else if (key == "adid") {
                    adid = value;
                } else if (key == "jsonResponse") {
                    jsonResponse = value;
                }
            }

            return new AdjustSessionSuccess(message, timestamp, adid, jsonResponse);
        }

        private static function getSessionFailFromResponse(response:String):AdjustSessionFailure {
            var adid:String;
            var message:String;
            var timestamp:String;
            var willRetry:Boolean;
            var jsonResponse:String;
            var parts:Array = response.split("__");

            for (var i:int = 0; i < parts.length; i++) {
                var field:Array = parts[i].split("==");
                var key:String = field[0];
                var value:String = field[1];

                if (key == "message") {
                    message = value;
                } else if (key == "timestamp") {
                    timestamp = value;
                } else if (key == "adid") {
                    adid = value;
                } else if (key == "willRetry") {
                    var tempVal:String = value;
                    willRetry = tempVal == "true";
                } else if (key == "jsonResponse") {
                    jsonResponse = value;
                }

            }

            return new AdjustSessionFailure(message, timestamp, adid, willRetry, jsonResponse);
        }


        private static function getDeferredDeeplinkFromResponse(response:String):String {
            return response;
        }

        private static function getAttributionFromResponse(response:String):AdjustAttribution {
            var trackerToken:String;
            var trackerName:String;
            var campaign:String;
            var network:String;
            var creative:String;
            var adgroup:String;
            var clickLabel:String;
            var costType:String;
            var costAmount:Number;
            var costCurrency:String;
            var fbInstallReferrer:String;
            var jsonResponse:String;
            var parts:Array = response.split("__");

            for (var i:int = 0; i < parts.length; i++) {
                var field:Array = parts[i].split("==");
                var key:String = field[0];
                var value:String = field[1];

                if (key == "trackerToken") {
                    trackerToken = value;
                } else if (key == "trackerName") {
                    trackerName = value;
                } else if (key == "campaign") {
                    campaign = value;
                } else if (key == "network") {
                    network = value;
                } else if (key == "creative") {
                    creative = value;
                } else if (key == "adgroup") {
                    adgroup = value;
                } else if (key == "clickLabel") {
                    clickLabel = value;
                } else if (key == "costType") {
                    costType = value;
                } else if (key == "costAmount") {
                    costAmount = Number(value);
                } else if (key == "costCurrency") {
                    costCurrency = value;
                } else if (key == "fbInstallReferrer") {
                    fbInstallReferrer = value;
                } else if (key == "jsonResponse") {
                    jsonResponse = value;
                }
            }

            return new AdjustAttribution(
                trackerToken,
                trackerName,
                campaign,
                network,
                creative,
                adgroup,
                clickLabel,
                costType,
                costAmount,
                costCurrency,
                fbInstallReferrer,
                jsonResponse);
        }

        private static function getPurchaseVerificationResultFromResponse(response:String):AdjustPurchaseVerificationResult {
            var verificationStatus:String;
            var message:String;
            var code:Number;
            var parts:Array = response.split("__");

            for (var i:int = 0; i < parts.length; i++) {
                var field:Array = parts[i].split("==");
                var key:String = field[0];
                var value:String = field[1];

                if (key == "verificationStatus") {
                    verificationStatus = value;
                } else if (key == "message") {
                    message = value;
                } else if (key == "code") {
                    code = Number(value);
                }
            }

            return new AdjustPurchaseVerificationResult(code, message, verificationStatus);
        }
    }
}
