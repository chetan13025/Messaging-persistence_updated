package core;

import java.util.concurrent.ConcurrentHashMap;

public class EntityContext {

    private static final ConcurrentHashMap<String, String> IDS = new ConcurrentHashMap<>();

    public static void save(String key, String id) {
        IDS.put(key.toLowerCase(), id);
    }

    public static String get(String key) {
        String v = IDS.get(key.toLowerCase());
        if (v == null)
            throw new RuntimeException("No ID stored for: " + key);
        return v;
    }
}
