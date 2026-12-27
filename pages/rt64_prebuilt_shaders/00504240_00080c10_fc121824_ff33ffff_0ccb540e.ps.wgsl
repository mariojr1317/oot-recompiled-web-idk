enable dual_source_blending;

struct type_8 {
    member: i32,
    member_1: i32,
    member_2: i32,
    member_3: i32,
    member_4: i32,
    member_5: i32,
    member_6: i32,
    member_7: f32,
    member_8: f32,
    member_9: f32,
    member_10: f32,
    member_11: f32,
    member_12: f32,
    member_13: i32,
    member_14: i32,
    member_15: u32,
}

struct type_10 {
    member: array<type_8>,
}

struct type_14 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: vec2<u32>,
    member_3: vec2<u32>,
    member_4: vec3<f32>,
    member_5: u32,
    member_6: u32,
    member_7: u32,
    member_8: array<u32, 2>,
}

struct type_16 {
    member: array<type_14>,
}

struct type_18 {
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

struct type_20 {
    member: array<type_18>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
}

@group(0) @binding(3)
var<storage> global: type_10;
@group(0) @binding(4)
var<storage> global_1: type_16;
@group(0) @binding(5)
var<storage> global_2: type_20;
@group(1) @binding(0)
var global_3: texture_2d<f32>;
@group(1) @binding(8)
var global_4: sampler;
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;
var<private> global_10: vec4<f32>;

fn function_() {
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3833_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e55 = global_5;
    let _e56 = global_6;
    let _e57 = global_7;
    let _e58 = global_8;
    switch i32(0u) {
        default: {
            let _e61 = dpdx(_e56);
            let _e62 = dpdy(_e56);
            if (_e55.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e67 = global_2.member[_e58].member_2;
            let _e71 = global.member[_e67].member_7;
            let _e75 = global.member[_e67].member_8;
            let _e79 = global.member[_e67].member_9;
            let _e83 = global.member[_e67].member_10;
            let _e84 = global_2.member[_e58].member_2;
            let _e88 = global_1.member[_e84].member;
            let _e92 = global_1.member[_e84].member_1;
            let _e96 = global_1.member[_e84].member_4;
            let _e100 = global_1.member[_e84].member_6;
            let _e102 = ((_e100 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e106 = ((_e56 * 1f) * vec2<f32>(_e71, _e75));
                    phi_3800_ = _e106;
                    if !(_e102) {
                        phi_3800_ = (round((_e106 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e112 = phi_3800_;
                    phi_3806_ = _e112;
                    if ((_e100 & 32u) != 0u) {
                        phi_3806_ = (_e112 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e117 = phi_3806_;
                    let _e121 = fma(_e117, _e92, ((vec2<f32>(_e79, _e83) * _e88) * vec2<f32>(-0.25f, -0.25f)));
                    phi_3833_ = _e121;
                    if _e102 {
                        phi_3833_ = (round((_e121 * 8f)) * vec2<f32>(0.125f, 0.125f));
                    }
                    let _e126 = phi_3833_;
                    let _e128 = ((_e100 & 16u) != 0u);
                    if _e128 {
                        let _e129 = _e96.xy;
                        let _e131 = (_e129 / _e92);
                        let _e134 = textureSampleGrad(global_3, global_4, (_e126 / _e129), (_e61 / _e131), (_e62 / _e131));
                        phi_6595_ = _e134;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e137 = phi_3923_;
                        let _e139 = phi_3925_;
                        let _e141 = phi_3927_;
                        local = _e139;
                        local_1 = _e137;
                        local_2 = _e139;
                        if (_e141 < select(1u, 2u, _e128)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e145 = vec2<i32>(floor(_e126));
                            let _e147 = vec2<i32>(_e96.xy);
                            let _e158 = textureLoad(global_3, vec3<i32>(clamp(_e145.x, 0i, (_e147.x - 1i)), clamp(_e145.y, 0i, (_e147.y - 1i)), 0i).xy, 0i);
                            let _e159 = vec4((_e141 == 0u));
                            phi_3923_ = select(_e158, _e137, _e159);
                            phi_3925_ = select(_e139, _e158, _e159);
                            phi_3927_ = (_e141 + 1u);
                        }
                    }
                    if !(_e128) {
                        let _e279 = local_2;
                        phi_6579_ = _e279;
                    } else {
                        let _e167 = local;
                        let _e169 = local_1;
                        phi_6579_ = mix(_e167, _e169, vec4(fract(f32())));
                    }
                    let _e172 = phi_6579_;
                    phi_6594_ = _e172;
                    if ((_e100 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e172.x, _e172.y, _e172.z, select(0f, 1f, ((i32((round((_e172.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e189 = phi_6594_;
                    phi_6595_ = _e189;
                    break;
                }
            }
            let _e191 = phi_6595_;
            let _e194 = fma(_e191.xyz, _e57.xyz, vec3<f32>(0f, 0f, 0f));
            let _e197 = fma(_e191.w, _e57.w, 0f);
            let _e200 = fma(2.0078433f, step(_e194.x, -0.50392157f), _e194.x);
            let _e206 = fma(2.0078433f, step(_e194.y, -0.50392157f), _e194.y);
            let _e212 = fma(2.0078433f, step(_e194.z, -0.50392157f), _e194.z);
            let _e217 = fma(2.0078433f, step(_e197, -0.50392157f), _e197);
            let _e220 = clamp(fma(-2.0078433f, step(1.5039216f, _e217), _e217), 0f, 1f);
            let _e221 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e200), _e200), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e206), _e206), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e212), _e212), 0f, 1f), _e220);
            let _e231 = vec4<f32>(_e221.x, _e221.y, _e221.z, 0.02745098f);
            let _e235 = global_2.member[_e58].member_4;
            phi_11528_ = _e231;
            if (_e235 > 0u) {
                let _e256 = (f32(((_e235 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e231, vec4<f32>((f32(((_e235 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e235 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e235 >> u32(8u)) & 255u)) * 0.003921569f), _e256), vec4(_e256));
            }
            let _e261 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e220);
            phi_11530_ = _e261;
            phi_11531_ = true;
            break;
        }
    }
    let _e263 = phi_11529_;
    let _e265 = phi_11530_;
    let _e267 = phi_11531_;
    if !(_e267) {
        discard;
    }
    global_9 = _e265;
    global_10 = _e263;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e10 = global_9;
    let _e11 = global_10;
    return FragmentOutput(_e10, _e11);
}
