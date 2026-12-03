package com.adjust.googleinstallreferrer;

import java.util.HashMap;
import java.util.Map;

import com.adobe.fre.FREContext;
import com.adobe.fre.FREExtension;
import com.adobe.fre.FREFunction;

public class AdjustGoogleInstallReferrerExtension implements FREExtension {
    @Override
    public void initialize() {
    }

    @Override
    public FREContext createContext(String contextType) {
        return new FREContext() {
            @Override
            public Map<String, FREFunction> getFunctions() {
                return new HashMap<String, FREFunction>();
            }

            @Override
            public void dispose() {
            }
        };
    }

    @Override
    public void dispose() {
    }
}
