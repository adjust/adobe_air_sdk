package com.adjust.sdk {
    public class AdjustStoreInfo {
        private var storeName:String;
        private var storeAppId:String;

        public function AdjustStoreInfo(storeName:String) {
            this.storeName = storeName;
        }

        public function setStoreAppId(storeAppId:String):void {
            this.storeAppId = storeAppId;
        }

        // getters

        public function getStoreName():String {
            return this.storeName;
        }

        public function getStoreAppId():String {
            return this.storeAppId;
        }
    }
}
