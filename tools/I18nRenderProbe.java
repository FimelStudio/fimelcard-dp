import java.nio.file.*;
import java.util.*;
import com.google.gson.*;
import com.mojang.serialization.JsonOps;
import net.minecraft.locale.Language;
import net.minecraft.network.chat.*;
import net.minecraft.network.chat.contents.KeybindResolver;
import net.minecraft.util.FormattedCharSequence;

// Uses the installed game's own component codec and translation visitor.
class I18nRenderProbe {
    public static void main(String[] args) throws Exception {
        net.minecraft.SharedConstants.tryDetectVersion();
        net.minecraft.server.Bootstrap.bootStrap();
        JsonObject fixture = JsonParser.parseString(Files.readString(Path.of(args[0]))).getAsJsonObject();
        int checked = 0;
        for (String locale : List.of("zh_cn", "en_us", "ja_jp")) {
            Map<String, String> words = new HashMap<>();
            fixture.getAsJsonObject(locale).entrySet().forEach(e -> words.put(e.getKey(), e.getValue().getAsString()));
            Language.inject(new Language() {
                public String getOrDefault(String key, String fallback) { return words.getOrDefault(key, fallback); }
                public boolean has(String key) { return words.containsKey(key); }
                public boolean isDefaultRightToLeft() { return false; }
                public FormattedCharSequence getVisualOrder(FormattedText text) { return FormattedCharSequence.EMPTY; }
            });
            for (boolean rebound : List.of(false, true)) {
                KeybindResolver.setKeyResolver(key -> () -> Component.literal(rebound ? "Custom binding" : switch(key) {
                    case "key.use" -> locale.equals("zh_cn") ? "鼠标右键" : locale.equals("ja_jp") ? "\u53f3\u30dc\u30bf\u30f3" : "Right Button";
                    case "key.attack" -> locale.equals("zh_cn") ? "鼠标左键" : locale.equals("ja_jp") ? "\u5de6\u30dc\u30bf\u30f3" : "Left Button";
                    default -> key;
                }));
                for (JsonElement input : fixture.getAsJsonArray("components")) {
                    JsonObject record = input.getAsJsonObject();
                    for (String font : List.of("minecraft:default_mod", "minecraft:default_neg")) {
                        JsonObject wrapper = new JsonObject();
                        wrapper.addProperty("text", ""); wrapper.addProperty("font", font);
                        JsonArray extra = new JsonArray(); extra.add(record.get("component")); wrapper.add("extra", extra);
                        var decoded = ComponentSerialization.CODEC.parse(JsonOps.INSTANCE, wrapper);
                        if (record.has("invalid")) {
                            if (decoded.error().isEmpty()) throw new AssertionError("Expected invalid component: " + record.get("key"));
                            checked++; continue;
                        }
                        Component component = decoded.getOrThrow();
                        String text = component.getString();
                        if (java.util.regex.Pattern.compile("(?<!%)%\\d+\\$s").matcher(text).find()) throw new AssertionError(locale + " unresolved format argument: " + record.get("key") + " => " + text);
                        if (text.contains("fimel_card.")) throw new AssertionError(locale + " literal key: " + record.get("key") + " => " + text);
                        component.visit((style, part) -> {
                            if (!style.getFont().toString().contains(font)) throw new AssertionError("Font inheritance: " + style + " / " + part);
                            return Optional.empty();
                        }, Style.EMPTY);
                        checked++;
                    }
                }
            }
        }
        System.out.println("I18N_RENDER_PASS " + checked);
    }
}
