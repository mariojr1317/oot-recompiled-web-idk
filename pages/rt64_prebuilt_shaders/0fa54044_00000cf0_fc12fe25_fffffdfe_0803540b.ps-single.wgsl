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

    let _e24 = global_2;
    let _e25 = global_5;
    switch i32(0u) {
        default: {
            let _e31 = global_1.member[_e25].member;
            if (_e24.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e36 = global.member[_e31].member_5;
            let _e40 = vec4<f32>(_e36.x, _e36.y, _e36.z, 1f);
            let _e46 = vec4<f32>(_e40.x, _e40.y, _e40.z, min(0.03137255f, 0.02745098f));
            let _e50 = global_1.member[_e25].member_4;
            phi_11533_ = _e46;
            if (_e50 > 0u) {
                let _e71 = (f32(((_e50 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e46, vec4<f32>((f32(((_e50 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e50 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e50 >> u32(8u)) & 255u)) * 0.003921569f), _e71), vec4(_e71));
            }
            let _e76 = phi_11533_;
            phi_11534_ = _e76;
            phi_11535_ = true;
            break;
        }
    }
    let _e78 = phi_11534_;
    let _e80 = phi_11535_;
    if !(_e80) {
        discard;
    }
    global_6 = _e78;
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
