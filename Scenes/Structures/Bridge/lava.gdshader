
shader_type spatial;

render_mode cull_disabled, specular_disabled;

uniform vec4 lava_color : source_color = vec4(0.8, 0.08, 0.01, 1.0);
uniform vec4 hot_color : source_color = vec4(1.0, 0.4, 0.03, 1.0);
uniform vec4 core_color : source_color = vec4(1.0, 0.9, 0.25, 1.0);

uniform float emission_strength : hint_range(0.0, 10.0) = 2.0;
uniform float movement_speed : hint_range(0.0, 3.0) = 0.25;
uniform float scale : hint_range(0.1, 10.0) = 2.0;
uniform float contrast : hint_range(0.1, 5.0) = 1.5;

varying vec3 local_pos;
varying vec3 local_normal;

void vertex() {
    local_pos = VERTEX;
    local_normal = NORMAL;
}

float noise_pattern(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);

    f = f * f * (3.0 - 2.0 * f);

    float a = fract(sin(dot(i, vec2(127.1, 311.7))) * 43758.5453);
    float b = fract(sin(dot(i + vec2(1.0, 0.0), vec2(127.1, 311.7))) * 43758.5453);
    float c = fract(sin(dot(i + vec2(0.0, 1.0), vec2(127.1, 311.7))) * 43758.5453);
    float d = fract(sin(dot(i + vec2(1.0, 1.0), vec2(127.1, 311.7))) * 43758.5453);

    return mix(
        mix(a, b, f.x),
        mix(c, d, f.x),
        f.y
    );
}

float lava_pattern(vec2 p) {
    float t = TIME * movement_speed;

    float warp1 = noise_pattern(p * 0.8 + vec2(t, -t * 0.5));
    float warp2 = noise_pattern(p * 0.8 + vec2(-t * 0.4, t));

    vec2 distorted = p + vec2(warp1, warp2) * 1.5;

    float n1 = noise_pattern(distorted + vec2(t, t * 0.4));
    float n2 = noise_pattern(distorted * 2.0 - vec2(t * 0.7, t));

    return pow(
        clamp(n1 * 0.65 + n2 * 0.35, 0.0, 1.0),
        contrast
    );
}

void fragment() {
    // Triplanar: três projeções diferentes
    vec3 weights = pow(abs(normalize(local_normal)), vec3(8.0));
    weights /= max(weights.x + weights.y + weights.z, 0.0001);

    vec2 uv_x = local_pos.zy * scale;
    vec2 uv_y = local_pos.xz * scale;
    vec2 uv_z = local_pos.xy * scale;

    float pattern_x = lava_pattern(uv_x);
    float pattern_y = lava_pattern(uv_y);
    float pattern_z = lava_pattern(uv_z);

    float pattern =
        pattern_x * weights.x +
        pattern_y * weights.y +
        pattern_z * weights.z;

    // Cores da lava
    vec3 lava = mix(
        lava_color.rgb,
        hot_color.rgb,
        smoothstep(0.25, 0.55, pattern)
    );

    lava = mix(
        lava,
        core_color.rgb,
        smoothstep(0.65, 0.85, pattern)
    );

    ALBEDO = lava;
    EMISSION = lava * emission_strength;

    ROUGHNESS = 1.0;
    METALLIC = 0.0;
}
