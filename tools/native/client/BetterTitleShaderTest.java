import java.nio.FloatBuffer;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import net.minecraft.client.gui.screens.inventory.tooltip.DefaultTooltipPositioner;
import org.joml.Matrix4f;
import org.lwjgl.BufferUtils;
import org.lwjgl.glfw.GLFW;
import org.lwjgl.opengl.GL;
import static org.lwjgl.opengl.GL33C.*;

/** Actual GPU vertex transformation; hidden context, no game or world opened. */
public class BetterTitleShaderTest {
    static final String VANILLA = """
        #version 330
        uniform mat4 ProjMat;
        uniform mat4 ModelViewMat;
        in vec3 Position;
        void main() { gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0); }
        """;
    // Frozen pre-fix decoding: compatibility oracle for the HUD and a real
    // reproduction of ordinary tooltip vertices disappearing at x=750.
    static final String LEGACY = """
        #version 330
        uniform mat4 ProjMat;
        uniform mat4 ModelViewMat;
        in vec3 Position;
        void main() {
            vec2 pixel = vec2(ProjMat[0][0], -ProjMat[1][1]);
            vec2 title = vec2(1.0, 63.2 * pixel.y);
            vec2 origins[10] = vec2[10](title, vec2(1,2), vec2(1,0), vec2(0,1),
                vec2(2,1), vec2(0,2), vec2(2,2), vec2(0,0), vec2(2,0), vec2(1,1));
            vec2 pos = Position.xy + vec2(750.0);
            int origin = int(mod(floor(pos.x / 1500.0), 10.0));
            pos.y -= 0.5 * floor(pos.x / 15000.0);
            pos.x = mod(pos.x, 1500.0);
            pos -= vec2(750.0);
            gl_Position = ProjMat * ModelViewMat * vec4(pos, Position.z, 1.0);
            gl_Position.xy += origins[origin] - title;
        }
        """;
    static int assertions;
    static void check(boolean value, String message) {
        if (!value) throw new AssertionError(message);
        assertions++;
    }
    static int program(String source) {
        int shader=glCreateShader(GL_VERTEX_SHADER);
        glShaderSource(shader,source);glCompileShader(shader);
        check(glGetShaderi(shader,GL_COMPILE_STATUS)==GL_TRUE,glGetShaderInfoLog(shader));
        int program=glCreateProgram();glAttachShader(program,shader);
        glTransformFeedbackVaryings(program,new CharSequence[]{"gl_Position"},GL_INTERLEAVED_ATTRIBS);
        glLinkProgram(program);
        check(glGetProgrami(program,GL_LINK_STATUS)==GL_TRUE,glGetProgramInfoLog(program));
        glDeleteShader(shader);return program;
    }
    static float[] transform(int program,List<float[]> positions,int width,int height) {
        return transform(program,positions,width,height,new Matrix4f(),new float[]{1,1,1,1});
    }
    static float[] transform(int program,List<float[]> positions,int width,int height,Matrix4f model,float[] rgba) {
        glUseProgram(program);
        FloatBuffer matrix=BufferUtils.createFloatBuffer(16);
        new Matrix4f().setOrtho(0,width,height,0,-1000,1000).get(matrix);
        glUniformMatrix4fv(glGetUniformLocation(program,"ProjMat"),false,matrix);
        model.get(matrix);glUniformMatrix4fv(glGetUniformLocation(program,"ModelViewMat"),false,matrix);
        int vao=glGenVertexArrays();glBindVertexArray(vao);
        int vertices=glGenBuffers();glBindBuffer(GL_ARRAY_BUFFER,vertices);
        FloatBuffer points=BufferUtils.createFloatBuffer(positions.size()*3);
        for(float[] position:positions)points.put(position);
        points.flip();glBufferData(GL_ARRAY_BUFFER,points,GL_STREAM_DRAW);
        int location=glGetAttribLocation(program,"Position");
        glEnableVertexAttribArray(location);glVertexAttribPointer(location,3,GL_FLOAT,false,0,0);
        int color=glGetAttribLocation(program,"Color");if(color>=0)glVertexAttrib4f(color,rgba[0],rgba[1],rgba[2],rgba[3]);
        int uv=glGetAttribLocation(program,"UV0");if(uv>=0)glVertexAttrib2f(uv,0,0);
        int feedback=glGenBuffers();glBindBuffer(GL_TRANSFORM_FEEDBACK_BUFFER,feedback);
        glBufferData(GL_TRANSFORM_FEEDBACK_BUFFER,(long)positions.size()*16,GL_STREAM_READ);
        glBindBufferBase(GL_TRANSFORM_FEEDBACK_BUFFER,0,feedback);
        glEnable(GL_RASTERIZER_DISCARD);glBeginTransformFeedback(GL_POINTS);
        glDrawArrays(GL_POINTS,0,positions.size());glEndTransformFeedback();glDisable(GL_RASTERIZER_DISCARD);
        float[] result=new float[positions.size()*4];glGetBufferSubData(GL_TRANSFORM_FEEDBACK_BUFFER,0,result);
        glDeleteBuffers(feedback);glDeleteBuffers(vertices);glDeleteVertexArrays(vao);
        check(glGetError()==GL_NO_ERROR,"OpenGL error during transform feedback");return result;
    }
    public static void main(String[] args) throws Exception {
        check(GLFW.glfwInit(),"GLFW initialization failed");
        GLFW.glfwWindowHint(GLFW.GLFW_VISIBLE,GLFW.GLFW_FALSE);
        GLFW.glfwWindowHint(GLFW.GLFW_CONTEXT_VERSION_MAJOR,3);GLFW.glfwWindowHint(GLFW.GLFW_CONTEXT_VERSION_MINOR,3);
        long window=GLFW.glfwCreateWindow(16,16,"Fimel shader regression",0,0);
        check(window!=0,"Hidden OpenGL context creation failed");GLFW.glfwMakeContextCurrent(window);GL.createCapabilities();
        JsonObject input=JsonParser.parseString(Files.readString(Path.of(args[0]))).getAsJsonObject();
        int actual=program(input.get("shader").getAsString()),vanilla=program(VANILLA),legacy=program(LEGACY);
        int tooltipVertices=0,reproduced=0;
        for(int width:new int[]{320,640,960,1280,1920,2560,3840,7680,16384,32768}) {
            int height=Math.max(240,width*9/16);List<float[]> points=new ArrayList<>();
            // Short and long tooltips at both edges and across the old cutoff.
            for(int mouseX:new int[]{0,40,width/2,749,750,751,width-20,width-1})
                for(int tooltipWidth:new int[]{24,60,90,180,Math.max(width/2,200)}) {
                    var position=DefaultTooltipPositioner.INSTANCE.positionTooltip(width,height,Math.min(mouseX,width-1),height/2,tooltipWidth,30);
                    for(int dx:new int[]{0,tooltipWidth/2,tooltipWidth})
                        for(int dy:new int[]{0,9,20})points.add(new float[]{position.x()+dx,position.y()+dy,0});
                }
            float[] expected=transform(vanilla,points,width,height),found=transform(actual,points,width,height),old=transform(legacy,points,width,height);
            for(int i=0;i<found.length;i++) {
                check(Math.abs(found[i]-expected[i])<0.00001,"Ordinary tooltip shifted at width="+width+", vertex="+(i/4));
                if(Math.abs(old[i]-expected[i])>.01)reproduced++;
            }
            tooltipVertices+=points.size();
        }
        check(reproduced>0,"Original tooltip disappearance was not reproduced");
        // Mod UI coordinates can be large while the final vertex is on screen.
        // Test both visible and clipped vertices under translated/scaled poses,
        // as well as the old probe's cyan and shadow/transparent colours.
        int modVertices=0;
        float[][] colours={{1,1,1,1},{18f/255,254f/255,220f/255,1},
            {0.065f,1,0.86f,1},{0.25f,0.25f,0.25f,1},{1,0,0,0.5f}};
        for(float offset:new float[]{-22560000,-60000,-30001,0,30001,60000,22560000})
            for(float scale:new float[]{0.5f,1,2}) {
                Matrix4f model=new Matrix4f().scaling(scale,scale,1).translate(-offset,0,0);
                List<float[]> points=new ArrayList<>();
                for(float x:new float[]{-20,0,20,319,640,660})
                    for(float y:new float[]{0,12,180,360})
                        for(float z:new float[]{-10,0,10})points.add(new float[]{offset+x,y,z});
                for(float[] colour:colours) {
                    float[] vanillaMod=transform(vanilla,points,640,360,model,colour);
                    float[] actualMod=transform(actual,points,640,360,model,colour);
                    for(int i=0;i<actualMod.length;i++)
                        check(Math.abs(vanillaMod[i]-actualMod[i])<0.00001,
                            "Mod UI text changed: offset="+offset+", scale="+scale+", component="+i);
                    modVertices+=points.size();
                }
            }
        List<float[]> before=new ArrayList<>(),after=new ArrayList<>();
        for(var entry:input.getAsJsonObject("advances").entrySet()) {
            float marked=entry.getValue().getAsFloat();
            int raw=(Integer.parseInt(Integer.toHexString(entry.getKey().codePointAt(0)))-2500)*15000;
            for(int origin=0;origin<10;origin++)for(float x:new float[]{-140,-10.5f,0,50.5f,320}) {
                before.add(new float[]{raw+origin*1500+x,100,0});
                after.add(new float[]{marked+origin*1500+x,100,0});
            }
        }
        float[] expected=transform(legacy,before,640,360),found=transform(actual,after,640,360);
        float maxDrift=0;
        for(int i=0;i<found.length;i++) {
            float pixels=Math.abs(found[i]-expected[i])*(i%4==0?320:i%4==1?180:1);
            maxDrift=Math.max(maxDrift,pixels);
            check(pixels<=0.51,"HUD anchoring changed at vertex="+(i/4)+", component="+(i%4)+", drift="+pixels);
        }
        JsonObject result=new JsonObject();result.addProperty("tooltip_vertices",tooltipVertices);
        result.addProperty("hud_vertices",after.size());result.addProperty("reproduced_old_errors",reproduced);
        result.addProperty("mod_ui_vertices",modVertices);
        result.addProperty("max_hud_subpixel_drift",maxDrift);result.addProperty("assertions",assertions);
        result.addProperty("renderer",glGetString(GL_RENDERER));result.addProperty("errors",0);
        Files.writeString(Path.of(args[1]),result+"\n");System.out.println(result);
        glDeleteProgram(actual);glDeleteProgram(vanilla);glDeleteProgram(legacy);
        GLFW.glfwDestroyWindow(window);GLFW.glfwTerminate();
    }
}
