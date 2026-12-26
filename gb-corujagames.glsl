// Desenvolvedora Heloisa Lima | https://github.com/heloisatech
// LCD monocromático para Gambatte. Entrada em tons de cinza.
#ifdef GL_ES
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
#endif
#if defined(VERTEX)
attribute vec4 VertexCoord;
attribute vec4 TexCoord;
uniform mat4 MVPMatrix;
varying vec2 uv;
void main(){
    gl_Position = MVPMatrix * VertexCoord;
    uv = TexCoord.xy;
}
#elif defined(FRAGMENT)
#pragma parameter LCD_LIGHT "Brilho do LCD" 0.36 0.30 1.10 0.01
#pragma parameter LCD_GRID "Grade LCD" 0.08 0.0 1.0 0.01
#pragma parameter SOFTNESS "Suavizacao" 0.55 0.0 1.0 0.05
#pragma parameter INSET "Margem interna (%)" 1.5 0.0 5.0 0.5
#pragma parameter RIM_SHADE "Sombra da borda" 0.85 0.0 1.0 0.05
#pragma parameter LCD_DEPTH "Profundidade LCD" 0.55 0.0 0.65 0.05
#pragma parameter LCD_SAT "Saturacao LCD" 0.78 0.0 1.0 0.01
#pragma parameter CHECK_BLEND "Suavizar quadriculado" 0.00 0.0 1.0 0.05
#pragma parameter LCD_CONTRAST "Contraste LCD" 0.95 0.70 1.10 0.01
#pragma parameter CURVE_AA "Suavizar contornos" 0.80 0.0 1.0 0.05
#pragma parameter LCD_FOCUS "Nitidez dos detalhes" 0.40 0.0 1.0 0.05
#ifdef PARAMETER_UNIFORM
uniform float LCD_FOCUS;
uniform float LCD_LIGHT;
uniform float LCD_GRID;
uniform float SOFTNESS;
uniform float INSET;
uniform float RIM_SHADE;
uniform float LCD_DEPTH;
uniform float LCD_SAT;
uniform float CURVE_AA;
uniform float LCD_CONTRAST;
uniform float CHECK_BLEND;
#else
#define LCD_FOCUS 0.40
#define LCD_LIGHT 0.50
#define LCD_GRID 0.08
#define SOFTNESS 0.55
#define INSET 1.5
#define RIM_SHADE 0.85
#define LCD_DEPTH 0.55
#define LCD_SAT 0.78
#define CURVE_AA 0.80
#define LCD_CONTRAST 0.95
#define CHECK_BLEND 0.00
#endif
uniform sampler2D Texture;
uniform vec2 TextureSize;
uniform vec2 InputSize;
uniform vec2 OutputSize;
varying vec2 uv;
void main(){
    // Uma medida inteira comum para os quatro lados da área de jogo.
    float widthPx=floor(min(OutputSize.x,OutputSize.y)*INSET*.01+.5);
    vec2 pos=uv*TextureSize/InputSize*OutputSize;
    vec2 dist=min(pos,OutputSize-pos);
    float nearest=min(dist.x,dist.y);
    vec2 activeSize=max(OutputSize-2.*widthPx,vec2(1.));
    vec2 p=(pos-widthPx)*InputSize/activeSize;
    if (widthPx>0. && nearest<widthPx) {
        float edgeDistance=nearest/max(1.,widthPx);
        float shade=.60*(1.-smoothstep(0.,.98,edgeDistance))
                   +.14*smoothstep(.80,1.,edgeDistance);
        // Média local de quatro amostras próximas da borda ativa.
        vec2 center=clamp(p,vec2(1.5),InputSize-1.5);
        vec2 stepUV=1./TextureSize;
        vec2 limit=InputSize-1.;
        vec2 u=clamp(center-vec2(2.),vec2(1.),limit);
        vec2 z=clamp(center+vec2(2.),vec2(1.),limit);
        float level=.25*(texture2D(Texture,u*stepUV).r+
                         texture2D(Texture,z*stepUV).r+
                         texture2D(Texture,vec2(u.x,z.y)*stepUV).r+
                         texture2D(Texture,vec2(z.x,u.y)*stepUV).r);
        // A margem reage à cena com contraste reduzido.
        vec3 tone=mix(vec3(49.,56.,32.),vec3(74.,79.,29.),level);
        tone *= 0.7+0.5*LCD_LIGHT;
        vec3 rim=mix(tone,vec3(12.,15.,6.),RIM_SHADE*shade);
        gl_FragColor=vec4(rim/255.,1.);
        return;
    }
    // Filtragem bilinear em uma faixa ajustável ao redor das bordas.
    vec2 q=p-0.5;
    vec2 weight=clamp((fract(q)-0.5)/max(0.001,mix(SOFTNESS,1.0,CURVE_AA*.75))+0.5,0.,1.);
    // Acentua as transicoes sem ultrapassar os tons originais.
    weight=mix(weight,smoothstep(vec2(0.),vec2(1.),weight),LCD_FOCUS);
    vec2 coord=clamp(floor(q)+0.5+weight,vec2(0.5),InputSize-0.5);
    float v=texture2D(Texture,coord/TextureSize).r;
    // Detecta alternância diagonal no bloco local 2 x 2.
    vec2 lo=clamp(floor(q)+.5,vec2(.5),InputSize-.5)/TextureSize;
    vec2 hi=clamp(floor(q)+1.5,vec2(.5),InputSize-.5)/TextureSize;
    float tl=texture2D(Texture,lo).r;
    float br=texture2D(Texture,hi).r;
    float tr=texture2D(Texture,vec2(hi.x,lo.y)).r;
    float bl=texture2D(Texture,vec2(lo.x,hi.y)).r;
    float same=1.-smoothstep(.04,.24,max(abs(tl-br),abs(tr-bl)));
    float checkPattern=same*smoothstep(.12,.30,abs(tl-tr));
    // Detecta a diagonal mais uniforme. Em retas, o peso diagonal fica em zero.
    vec2 f=fract(q);
    float diagA=abs(tl-br);
    float diagB=abs(tr-bl);
    float diagonal=smoothstep(.06,.29,abs(diagA-diagB));
    float aa=CURVE_AA*diagonal*(1.-checkPattern);
    // Transição contínua nas bordas do bloco, sem leituras extras.
    float linearValue=mix(mix(tl,tr,f.x),mix(bl,br,f.x),f.y);
    float kink=tl+br-tr-bl;
    float bridgeA=min(f.x,f.y)-f.x*f.y;
    float bridgeB=max(f.x+f.y-1.,0.)-f.x*f.y;
    float tri=linearValue+kink*(diagA<diagB?bridgeA:bridgeB);
    // Volta ao perfil de interpolação comum na fronteira entre blocos.
    vec2 inner=smoothstep(vec2(0.),vec2(.20),min(f,1.-f));
    float contour=mix(linearValue,tri,.78);
    v=mix(v,contour,aa*inner.x*inner.y);
    v=mix(v,.25*(tl+br+tr+bl),checkPattern*CHECK_BLEND);
    vec3 a=vec3(28.,37.,26.);
    vec3 b=vec3(55.,66.,36.);
    vec3 c=vec3(80.,89.,38.);
    vec3 d=vec3(112.,110.,32.);
    vec3 w=clamp(3.*v-vec3(0.,1.,2.),0.,1.);
    vec3 ink=a+(b-a)*w.x+(c-b)*w.y+(d-c)*w.z;
    vec2 s=activeSize/InputSize;
    // O pigmento escuro projeta uma sombra suave sobre o plano de fundo.
    vec2 behind=clamp(p-vec2(.36,.48),vec2(.5),InputSize-.5);
    float back=texture2D(Texture,behind/TextureSize).r;
    float shadow=max(0.,v-back)*LCD_DEPTH*(1.-checkPattern*CHECK_BLEND);
    vec3 base=a+(ink-a)*LCD_LIGHT;
    vec2 edge=clamp((vec2(.19)-fract(p))*s+.5,0.,1.);
    float amount=max(edge.x,edge.y)*LCD_GRID*smoothstep(1.8,3.5,min(s.x,s.y));
    vec3 gap=mix(base,vec3(85.,91.,42.),.65);
    vec3 panel=mix(mix(base,gap,amount),a,shadow);
    vec3 mid=a+(vec3(103.,113.,40.)-a)*(.5*LCD_LIGHT);
    panel=mix(mid,panel,LCD_CONTRAST);
    float luminance=dot(panel,vec3(.299,.587,.114));
    panel=mix(vec3(luminance),panel,LCD_SAT);
    gl_FragColor=vec4(panel/255.,1.);
}
#endif
