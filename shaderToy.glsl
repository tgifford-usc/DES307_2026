// This commented out code already exists in the wrapper program, do not duplicate or edit
    /*
    this.fsPrefix = `# version 300 es
    precision highp float;
    in highp vec2 vTextureCoord;

    uniform vec3 iResolution;
    uniform float iTime;
    uniform float iTimeDelta;
    uniform int iFrame;
    uniform float iFrameRate;
    uniform vec4 iDate;
    uniform vec4 iMouse;
    */


// User editable part of opengl fragment shader program
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord.xy - 0.5 * iResolution.xy) / iResolution.y;

    vec3 topColor = vec3(0.90, 0.95, 1.00);
    vec3 bottomColor = vec3(0.18, 0.32, 0.58);
    float skyMix = clamp(0.5 + 0.5 * uv.y, 0.0, 1.0);
    vec3 color = mix(bottomColor, topColor, skyMix);

    vec2 mouseUV = (iMouse.xy - 0.5 * iResolution.xy) / iResolution.y;
    float hasMouse = step(0.001, dot(iMouse.xy, iMouse.xy));
    vec2 center = mix(vec2(0.0), mouseUV, hasMouse);
    float distToCenter = length(uv - center);
    float circle = smoothstep(0.24, 0.20, distToCenter);

    vec3 circleColor = vec3(1.00, 0.55, 0.20);
    color = mix(color, circleColor, circle);

    float glow = smoothstep(0.45, 0.0, distToCenter) * 0.25;
    color += glow * circleColor;

    fragColor = vec4(color, 1.0);
}

// This commented out code already exists in the wrapper program, do not duplicate or edit
/*
out vec4 fragColor;
    void main() {
      mainImage(fragColor, gl_FragCoord.xy);
}
*/