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

    let _e30 = global_2;
    let _e31 = global_4;
    let _e32 = global_5;
    switch i32(0u) {
        default: {
            let _e38 = global_1.member[_e32].member;
            if (_e30.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e43 = global.member[_e38].member;
            let _e46 = fma(_e31.xyz, _e43.xyz, vec3<f32>(0f, 0f, 0f));
            let _e48 = fma(0f, 0f, _e43.w);
            let _e50 = fma(2.0078433f, step(_e48, -0.50392157f), _e48);
            let _e52 = fma(-2.0078433f, step(1.5039216f, _e50), _e50);
            let _e55 = fma(2.0078433f, step(_e46.x, -0.50392157f), _e46.x);
            let _e60 = fma(2.0078433f, step(_e46.y, -0.50392157f), _e46.y);
            let _e65 = fma(2.0078433f, step(_e46.z, -0.50392157f), _e46.z);
            let _e70 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e55), _e55), fma(-2.0078433f, step(1.5039216f, _e60), _e60), fma(-2.0078433f, step(1.5039216f, _e65), _e65), _e52).xyz);
            let _e71 = fma(0f, 0f, _e52);
            let _e74 = fma(2.0078433f, step(_e70.x, -0.50392157f), _e70.x);
            let _e80 = fma(2.0078433f, step(_e70.y, -0.50392157f), _e70.y);
            let _e86 = fma(2.0078433f, step(_e70.z, -0.50392157f), _e70.z);
            let _e91 = fma(2.0078433f, step(_e71, -0.50392157f), _e71);
            let _e95 = clamp(fma(-2.0078433f, step(1.5039216f, _e91), _e91), 0f, 1f);
            let _e99 = global.member[_e38].member_4;
            let _e110 = ((((_e99.xyz * _e31.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e74), _e74), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e80), _e80), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e86), _e86), 0f, 1f), _e91).xyz * (1f - _e31.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e114 = vec4<f32>(_e110.x, _e110.y, _e110.z, _e95);
            let _e119 = vec4<f32>(_e114.x, _e114.y, _e114.z, _e95);
            let _e123 = global_1.member[_e32].member_4;
            phi_11533_ = _e119;
            if (_e123 > 0u) {
                let _e144 = (f32(((_e123 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e119, vec4<f32>((f32(((_e123 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e123 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e123 >> u32(8u)) & 255u)) * 0.003921569f), _e144), vec4(_e144));
            }
            let _e149 = phi_11533_;
            phi_11534_ = _e149;
            phi_11535_ = true;
            break;
        }
    }
    let _e151 = phi_11534_;
    let _e153 = phi_11535_;
    if !(_e153) {
        discard;
    }
    global_6 = _e151;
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
