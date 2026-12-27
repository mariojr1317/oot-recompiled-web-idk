struct type_9 {
    member: vec4<f32>,
    member_1: vec2<f32>,
    member_2: vec2<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec3<f32>,
    member_7: i32,
    member_8: vec3<f32>,
    member_9: i32,
    member_10: array<i32, 6>,
    member_11: array<i32, 2>,
}

struct type_11 {
    member: array<type_9>,
}

struct type_13 {
    member: u32,
    member_1: u32,
    member_2: u32,
    member_3: u32,
    member_4: u32,
    member_5: f32,
    member_6: f32,
    member_7: f32,
    member_8: f32,
    member_9: f32,
    member_10: f32,
    member_11: f32,
    member_12: f32,
}

struct type_15 {
    member: array<type_13>,
}

@group(0) @binding(2)
var<storage> global: type_11;
@group(0) @binding(5)
var<storage> global_1: type_15;
var<private> global_2: vec4<f32>;
var<private> global_3: vec2<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: u32;
var<private> global_6: vec4<f32>;

fn function_() {
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;

    let _e34 = global_2;
    let _e35 = global_4;
    let _e36 = global_5;
    switch i32(0u) {
        default: {
            let _e42 = global_1.member[_e36].member;
            if (_e34.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e47 = global.member[_e42].member;
            let _e51 = global.member[_e42].member_3;
            let _e54 = fma(_e35.xyz, _e47.xyz, vec3<f32>(0f, 0f, 0f));
            let _e56 = fma(0f, 0f, _e51.w);
            let _e58 = fma(2.0078433f, step(_e56, -0.50392157f), _e56);
            let _e63 = fma(2.0078433f, step(_e54.x, -0.50392157f), _e54.x);
            let _e68 = fma(2.0078433f, step(_e54.y, -0.50392157f), _e54.y);
            let _e73 = fma(2.0078433f, step(_e54.z, -0.50392157f), _e54.z);
            let _e78 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e63), _e63), fma(-2.0078433f, step(1.5039216f, _e68), _e68), fma(-2.0078433f, step(1.5039216f, _e73), _e73), fma(-2.0078433f, step(1.5039216f, _e58), _e58)).xyz);
            let _e81 = fma(2.0078433f, step(_e78.x, -0.50392157f), _e78.x);
            let _e87 = fma(2.0078433f, step(_e78.y, -0.50392157f), _e78.y);
            let _e93 = fma(2.0078433f, step(_e78.z, -0.50392157f), _e78.z);
            let _e101 = global.member[_e42].member_4;
            let _e112 = ((((_e101.xyz * _e35.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e81), _e81), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e87), _e87), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e93), _e93), 0f, 1f), f32()).xyz * (1f - _e35.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e116 = vec4<f32>(_e112.x, _e112.y, _e112.z, 1f);
            let _e122 = vec4<f32>(_e116.x, _e116.y, _e116.z, min(0.03137255f, 0.02745098f));
            let _e126 = global_1.member[_e36].member_4;
            phi_11533_ = _e122;
            if (_e126 > 0u) {
                let _e147 = (f32(((_e126 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e122, vec4<f32>((f32(((_e126 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e126 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e126 >> u32(8u)) & 255u)) * 0.003921569f), _e147), vec4(_e147));
            }
            let _e152 = phi_11533_;
            phi_11534_ = _e152;
            phi_11535_ = true;
            break;
        }
    }
    let _e154 = phi_11534_;
    let _e156 = phi_11535_;
    if !(_e156) {
        discard;
    }
    global_6 = _e154;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_2 = param;
    global_3 = param_1;
    global_4 = param_2;
    global_5 = param_3;
    function_();
    let _e9 = global_6;
    return _e9;
}
