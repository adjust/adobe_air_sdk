package com.adjust.sdk {
    public class AdjustRemoteTrigger {
        private var label:String;
        private var payloadJson:String;

        public function AdjustRemoteTrigger(label:String, payloadJson:String) {
            this.label = label;
            this.payloadJson = payloadJson;
        }

        // getters

        public function getLabel():String {
            return this.label;
        }

        public function getPayloadJson():String {
            return this.payloadJson;
        }
    }
}
