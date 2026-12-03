package com.adjust.sdk {
    public class AdjustDeeplink {
        private var deeplink:String;
        private var referrer:String;

        public function AdjustDeeplink(deeplink:String) {
            this.deeplink = deeplink;
        }

        public function setReferrer(referrer:String):void {
            this.referrer = referrer;
        }

        // getters

        public function getDeeplink():String {
            return this.deeplink;
        }

        public function getReferrer():String {
            return this.referrer;
        }
    }
}
