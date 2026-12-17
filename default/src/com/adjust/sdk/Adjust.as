package com.adjust.sdk {
    import flash.events.Event;
    import flash.events.EventDispatcher;

    public class Adjust extends EventDispatcher {
        // common

        public static function initSdk(adjustConfig:AdjustConfig):void {
            trace("Adjust: Adjust.initSdk called");
        }

        public static function enable():void {
            trace("Adjust: Adjust.enable called");
        }

        public static function disable():void {
            trace("Adjust: Adjust.disable called");
        }

        public static function switchToOfflineMode():void {
            trace("Adjust: Adjust.switchToOfflineMode called");
        }

        public static function switchBackToOnlineMode():void {
            trace("Adjust: Adjust.switchBackToOnlineMode called");
        }

        public static function trackEvent(adjustEvent:AdjustEvent):void {
            trace("Adjust: Adjust.trackEvent called");
        }

        public static function trackAdRevenue(adjustAdRevenue:AdjustAdRevenue):void {
            trace("Adjust: Adjust.trackAdRevenue called");
        }

        public static function trackThirdPartySharing(adjustThirdPartySharing:AdjustThirdPartySharing):void {
            trace("Adjust: Adjust.trackThirdPartySharing called");
        }

        public static function trackMeasurementConsent(measurementConsent:Boolean):void {
            trace("Adjust: Adjust.trackMeasurementConsent called");
        }

        public static function processDeeplink(adjustDeeplink:AdjustDeeplink):void {
            trace("Adjust: Adjust.processDeeplink called");
        }

        public static function processAndResolveDeeplink(
            adjustDeeplink:AdjustDeeplink,
            callback:Function):void {
            trace("Adjust: Adjust.processAndResolveDeeplink called");
        }

        public static function setPushToken(pushToken:String):void {
            trace("Adjust: Adjust.setPushToken called");
        }

        public static function gdprForgetMe():void {
            trace("Adjust: Adjust.gdprForgetMe called");
        }

        public static function addGlobalCallbackParameter(key:String, value:String):void {
            trace("Adjust: Adjust.addGlobalCallbackParameter called");
        }

        public static function removeGlobalCallbackParameter(key:String):void {
            trace("Adjust: Adjust.removeGlobalCallbackParameter called");
        }

        public static function removeGlobalCallbackParameters():void {
            trace("Adjust: Adjust.removeGlobalCallbackParameters called");
        }

        public static function addGlobalPartnerParameter(key:String, value:String):void {
            trace("Adjust: Adjust.addGlobalPartnerParameter called");
        }

        public static function removeGlobalPartnerParameter(key:String):void {
            trace("Adjust: Adjust.removeGlobalPartnerParameter called");
        }

        public static function removeGlobalPartnerParameters():void {
            trace("Adjust: Adjust.removeGlobalCallbackParameters called");
        }

        public static function isEnabled(callback:Function):void {
            trace("Adjust: Adjust.isEnabled called");
        }

        public static function getAdid(callback:Function):void {
            trace("Adjust: Adjust.getAdid called");
        }

        public static function getAttribution(callback:Function):void {
            trace("Adjust: Adjust.getAttribution called");
        }

        public static function getSdkVersion(callback:Function):void {
            trace("Adjust: Adjust.getSdkVersion called");
        }

        public static function getLastDeeplink(callback:Function):void {
            trace("Adjust: Adjust.getLastDeeplink called");
        }

        public static function getAdidWithTimeout(timeoutMs:int, callback:Function):void {
            trace("Adjust: Adjust.getAdidWithTimeout called");
        }

        public static function getAttributionWithTimeout(timeoutMs:int, callback:Function):void {
            trace("Adjust: Adjust.getAttributionWithTimeout called");
        }

        public static function getThirdPartySharingSettingsWithTimeout(timeoutMs:int, callback:Function):void {
            trace("Adjust: Adjust.getThirdPartySharingSettingsWithTimeout called");
        }

        public static function endFirstSessionDelay():void {
            trace("Adjust: Adjust.endFirstSessionDelay called");
        }

        public static function enableCoppaComplianceInDelay():void {
            trace("Adjust: Adjust.enableCoppaComplianceInDelay called");
        }

        public static function disableCoppaComplianceInDelay():void {
            trace("Adjust: Adjust.disableCoppaComplianceInDelay called");
        }

        public static function setExternalDeviceIdInDelay(externalDeviceId:String):void {
            trace("Adjust: Adjust.setExternalDeviceIdInDelay called");
        }

        public static function setExternalUserId(externalUserId:String):void {
            trace("Adjust: Adjust.setExternalUserId called");
        }

        public static function getExternalUserId(callback:Function):void {
            trace("Adjust: Adjust.getExternalUserId called");
        }

        public static function removeExternalUserId():void {
            trace("Adjust: Adjust.removeExternalUserId called");
        }

        // ios only

        public static function trackAppStoreSubscription(adjustAppStoreSubscription:AdjustAppStoreSubscription):void {
            trace("Adjust: Adjust.trackAppStoreSubscription called");
        }

        public static function verifyAppStorePurchase(
            adjustAppStorePurchase:AdjustAppStorePurchase,
            callback:Function):void {
            trace("Adjust: Adjust.verifyAppStorePurchase called");
        }

        public static function verifyAndTrackAppStorePurchase(
            adjustEvent:AdjustEvent,
            callback:Function):void {
            trace("Adjust: Adjust.verifyAndTrackAppStorePurchase called");
        }

        public static function getIdfa(callback:Function):void {
            trace("Adjust: Adjust.getIdfa called");
        }

        public static function getIdfv(callback:Function):void {
            trace("Adjust: Adjust.getIdfv called");
        }

        public static function getAppTrackingAuthorizationStatus(callback:Function):void {
            trace("Adjust: Adjust.getAppTrackingAuthorizationStatus called");
        }

        public static function requestAppTrackingAuthorization(callback:Function):void {
            trace("Adjust: Adjust.requestAppTrackingAuthorization called");
        }

        public static function updateSkanConversionValue(
            conversionValue:int,
            coarseValue:String,
            lockWindow:Boolean,
            callback:Function):void {
            trace("Adjust: Adjust.updateSkanConversionValue called");
        }

        // android only

        public static function trackPlayStoreSubscription(adjustPlayStoreSubscription:AdjustPlayStoreSubscription):void {
            trace("Adjust: Adjust.trackPlayStoreSubscription called");
        }

        public static function verifyPlayStorePurchase(
            adjustPlayStorePurchase:AdjustPlayStorePurchase,
            callback:Function):void {
            trace("Adjust: Adjust.verifyPlayStorePurchase called");
        }

        public static function verifyAndTrackPlayStorePurchase(
            adjustEvent:AdjustEvent,
            callback:Function):void {
            trace("Adjust: Adjust.verifyAndTrackPlayStorePurchase called");
        }

        public static function getGoogleAdId(callback:Function):void {
            trace("Adjust: Adjust.getGoogleAdId called");
        }

        public static function getAmazonAdId(callback:Function):void {
            trace("Adjust: Adjust.getAmazonAdId called");
        }

        public static function enablePlayStoreKidsComplianceInDelay():void {
            trace("Adjust: Adjust.enablePlayStoreKidsComplianceInDelay called");
        }

        public static function disablePlayStoreKidsComplianceInDelay():void {
            trace("Adjust: Adjust.disablePlayStoreKidsComplianceInDelay called");
        }

        // testing only

        public static function onResume():void {
            trace("Adjust: Adjust.onResume called");
        }

        public static function onPause():void {
            trace("Adjust: Adjust.onPause called");
        }

        public static function setTestOptions(testOptions:AdjustTestOptions):void {
            trace("Adjust: Adjust.setTestOptions called");
        }

        public static function teardown():void {
            trace("Adjust: Adjust.teardown called");
        }
    }
}
