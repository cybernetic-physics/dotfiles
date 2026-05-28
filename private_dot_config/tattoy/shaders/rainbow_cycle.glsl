// Rainbow text, untouched background. The key is that we *read* the terminal
// contents via iChannel0 and multiply by the rainbow color. Black pixels
// (background) stay black because 0 * rainbow = 0. Bright pixels (text) get
// tinted by the current rainbow hue.

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 src = texture(iChannel0, uv);

    vec3 rainbow = 0.5 + 0.5 * cos(
        iTime * 1.3 + uv.x * 6.28318 + vec3(0.0, 2.09439, 4.18879)
    );

    // Keep the pixel's original brightness envelope; only replace the hue.
    float lum = dot(src.rgb, vec3(0.299, 0.587, 0.114));
    fragColor = vec4(rainbow * lum * 2.0, src.a);
}
