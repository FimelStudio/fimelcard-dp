import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.mojang.serialization.JsonOps;
import net.minecraft.SharedConstants;
import net.minecraft.server.Bootstrap;
import net.minecraft.client.gui.Font;
import net.minecraft.client.gui.GlyphSource;
import net.minecraft.client.gui.components.FocusableTextWidget;
import net.minecraft.client.gui.font.glyphs.BakedGlyph;
import net.minecraft.client.gui.font.glyphs.EffectGlyph;
import net.minecraft.client.gui.font.glyphs.EmptyGlyph;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.ComponentSerialization;
import net.minecraft.network.chat.FontDescription;
import net.minecraft.util.FormattedCharSequence;
import net.minecraft.util.RandomSource;

/** Native client wrapping/centering, with transparent metric-only glyphs.
 *  No client window, GL context, server, world or player data is needed.
 *  Bitmap pixels/upload bounds are checked separately by the asset checker.
 */
public class DialogGlyphLayoutTest {
    static int assertions;
    static void check(boolean ok,String label) {
        if(!ok)throw new AssertionError(label);
        assertions++;
    }
    static String fontId(FontDescription description) {
        if(description instanceof FontDescription.Resource resource)return resource.id().toString();
        throw new AssertionError("Unexpected font description: "+description);
    }
    static final class Metrics implements GlyphSource {
        final JsonObject definition;
        final Map<Integer,BakedGlyph> cache=new HashMap<>();
        Metrics(JsonObject definition) {this.definition=definition;}
        float width(int codepoint) {
            if(codepoint==10)return 0;
            var width=definition.getAsJsonObject("advances").get(Integer.toString(codepoint));
            if(width!=null)return width.getAsFloat();
            if(definition.has("fallback"))return definition.get("fallback").getAsFloat();
            throw new AssertionError("Missing glyph metric U+"+Integer.toHexString(codepoint));
        }
        boolean bitmap(int codepoint) {return definition.getAsJsonObject("bitmaps").has(Integer.toString(codepoint));}
        @Override public BakedGlyph getGlyph(int codepoint) {
            return cache.computeIfAbsent(codepoint,key->new EmptyGlyph(width(key)).bake(null));
        }
        @Override public BakedGlyph getRandomGlyph(RandomSource random,int codepoint) {return getGlyph(codepoint);}
    }
    public static void main(String[] args) throws Exception {
        SharedConstants.tryDetectVersion();
        Bootstrap.bootStrap();
        JsonObject input=JsonParser.parseString(Files.readString(Path.of(args[0]))).getAsJsonObject();
        Map<String,Metrics> metrics=new HashMap<>();
        input.getAsJsonObject("fonts").asMap().forEach((key,value)->metrics.put(key,new Metrics(value.getAsJsonObject())));
        Font font=new Font(new Font.Provider() {
            @Override public GlyphSource glyphs(FontDescription description) {
                Metrics result=metrics.get(fontId(description));
                if(result==null)throw new AssertionError("Unknown font: "+description);
                return result;
            }
            @Override public EffectGlyph effect() {throw new AssertionError("Unexpected GPU rendering");}
        });
        int cases=0;
        boolean reproduced=false;
        for(var value:input.getAsJsonArray("cases")) {
            JsonObject test=value.getAsJsonObject();String name=test.get("name").getAsString();
            Component contents=ComponentSerialization.CODEC.parse(JsonOps.INSTANCE,test.get("contents")).getOrThrow();
            int width=test.get("width").getAsInt();
            FocusableTextWidget widget=FocusableTextWidget.builder(contents,font).maxWidth(width).alwaysShowBorder(false)
                .backgroundFill(FocusableTextWidget.BackgroundFill.NEVER).build();
            int padding=widget.getPadding();
            check(padding==4,name+": native default padding changed");
            List<FormattedCharSequence> lines=font.split(contents,width-2*padding);
            int expectedLines=test.get("lines").getAsInt();
            check(lines.size()==expectedLines,name+": wrapped "+lines.size()+" lines, expected "+expectedLines);
            check(widget.getHeight()==expectedLines*9+2*padding,name+": native widget height inserts rows");
            JsonArray expected=test.getAsJsonArray("bitmap_x");
            for(int row=0;row<lines.size();row++) {
                var line=lines.get(row);float lineWidth=font.width(line);
                if(test.has("bitmap_x_rows"))expected=test.getAsJsonArray("bitmap_x_rows").get(row).getAsJsonArray();
                check(lineWidth<=width-2*padding,name+": line exceeds usable width");
                // MultiLineTextWidget centers each resulting line separately.
                float[] x={(widget.getWidth()-lineWidth)/2};
                List<Float> bitmapX=new ArrayList<>();
                List<Float> bitmapY=new ArrayList<>();
                final int rowIndex=row;
                line.accept((index,style,codepoint)->{
                    Metrics glyphs=metrics.get(fontId(style.getFont()));
                    if(glyphs.bitmap(codepoint)) {
                        bitmapX.add(x[0]);
                        var bitmap=glyphs.definition.getAsJsonObject("bitmaps").getAsJsonObject(Integer.toString(codepoint));
                        float y=rowIndex*9+bitmap.get("top").getAsFloat();bitmapY.add(y);
                        check(y+bitmap.get("height").getAsFloat()<=widget.getHeight()-padding,name+": bitmap extends beyond widget");
                    }
                    x[0]+=glyphs.width(codepoint);return true;
                });
                check(bitmapX.size()==expected.size(),name+": image layers split at row "+row);
                for(int i=0;i<expected.size();i++) {
                    float actual=bitmapX.get(i)-(widget.getWidth()-test.get("row_width").getAsFloat())/2;
                    check(Math.abs(actual-expected.get(i).getAsFloat())<0.001,name+": image layer shifts at row "+row+" column "+i);
                    if(test.has("bitmap_y_rows"))
                        check(Math.abs(bitmapY.get(i)-test.getAsJsonArray("bitmap_y_rows").get(row).getAsJsonArray().get(i).getAsFloat())<0.001,name+": wrong vertical icon gap");
                }
            }
            if(!reproduced && name.startsWith("inspect/")) {
                // Reproduce the reported bug with the actual old maxWidth.
                FocusableTextWidget old=FocusableTextWidget.builder(contents,font).maxWidth(width-8).build();
                check(old.getHeight()>widget.getHeight(),"Old inspection width must reproduce the split strips");
                reproduced=true;
            }
            cases++;
        }
        check(reproduced,"Inspection regression fixture missing");
        JsonObject result=new JsonObject();result.addProperty("cases",cases);result.addProperty("assertions",assertions);
        result.addProperty("native_padding",4);result.addProperty("reproduced_old_padding_wrap",reproduced);result.addProperty("errors",0);
        Files.writeString(Path.of(args[1]),result.toString()+"\n");System.out.println(result);
    }
}
