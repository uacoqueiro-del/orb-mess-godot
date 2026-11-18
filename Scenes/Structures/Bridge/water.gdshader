
shader_type spatial;

render_mode cull_disabled, specular_disabled;

uniform vec4 water_color : source_color = vec4(0.025, 0.25, 0.42, 1.0);
uniform vec4 wave_color : source_color = vec4(0.12, 0.42, 0.55, 1.0);

uniform vec3 flow_direction = vec3(1.0, 0.0, 0.0);

uniform float flow_speed : hint_range(0.0, 5.0) = 0.8;
uniform float wave_frequency : hint_range(1.0, 30.0) = 8.0;
uniform float wave_width : hint_range(0.01, 0.5) = 0.12;
uniform float wave_strength : hint_range(0.0, 1.0) = 0.5;

varying vec3 local_pos;
varying vec3 local_normal;

void vertex() {
    local_pos = VERTEX;
    local_normal = NORMAL;
}

vec2 safe_direction(vec2 dir) {
    if (length(dir) < 0.001) {
        return vec2(1.0, 0.0);
    }

    return normalize(dir);
}

float get_waves(vec2 p, vec2 direction) {
    direction = safe_direction(direction);

    float t = TIME * flow_speed;

    // Direção perpendicular à correnteza
    vec2 side = vec2(-direction.y, direction.x);

    // Ondas que avançam na direção da correnteza
    float flow = dot(p, direction) * wave_frequency - t * 4.0;

    // Pequena irregularidade nas ondas
    float distortion = sin(dot(p, side) * 2.0 + t) * 0.3;

    float wave = sin(flow + distortion);

    // Isola as cristas das ondas
    return smoothstep(
        1.0 - wave_width - wave_strength * 0.2,
        1.0 - wave_width,
        wave * 0.5 + 0.5
    );
}

void fragment() {
    vec3 weights = pow(
        abs(normalize(local_normal)),
        vec3(8.0)
    );

    weights /= max(
        weights.x + weights.y + weights.z,
        0.0001
    );

    vec3 dir = normalize(flow_direction);

    // Projeções para cada face
    float wx = get_waves(
        local_pos.zy,
        vec2(dir.z, dir.y)
    );

    float wy = get_waves(
        local_pos.xz,
        vec2(dir.x, dir.z)
    );

    float wz = get_waves(
        local_pos.xy,
        vec2(dir.x, dir.y)
    );

    float waves =
        wx * weights.x +
        wy * weights.y +
        wz * weights.z;

    // A água sempre mantém sua cor azul
    ALBEDO = mix(
        water_color.rgb,
        wave_color.rgb,
        waves * wave_strength
    );

    ROUGHNESS = 0.85;
    METALLIC = 0.0;
}
