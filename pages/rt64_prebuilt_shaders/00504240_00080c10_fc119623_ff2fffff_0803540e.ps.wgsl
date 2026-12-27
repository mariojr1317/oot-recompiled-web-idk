enable dual_source_blending;

struct type_10 {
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

struct type_12 {
    member: array<type_10>,
}

struct type_14 {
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

struct type_16 {
    member: array<type_14>,
}

struct type_20 {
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

struct type_22 {
    member: array<type_20>,
}

struct type_24 {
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

struct type_26 {
    member: array<type_24>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
}

@group(0) @binding(2)
var<storage> global: type_12;
@group(0) @binding(3)
var<storage> global_1: type_16;
@group(0) @binding(4)
var<storage> global_2: type_22;
@group(0) @binding(5)
var<storage> global_3: type_26;
@group(1) @binding(0)
var global_4: texture_2d<f32>;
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
    var phi_3911_: u32;
    var phi_3912_: u32;
    var phi_3913_: f32;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var phi_4046_: i32;
    var phi_4115_: i32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e60 = global_5;
    let _e61 = global_6;
    let _e62 = global_8;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_2;
            let _e79 = global_1.member[_e75].member_5;
            let _e83 = global_1.member[_e75].member_6;
            let _e87 = global_1.member[_e75].member_7;
            let _e91 = global_1.member[_e75].member_8;
            let _e95 = global_1.member[_e75].member_9;
            let _e99 = global_1.member[_e75].member_10;
            let _e103 = global_1.member[_e75].member_11;
            let _e107 = global_1.member[_e75].member_12;
            let _e108 = global_3.member[_e62].member_2;
            let _e112 = global_2.member[_e108].member;
            let _e116 = global_2.member[_e108].member_1;
            let _e120 = global_2.member[_e108].member_2;
            let _e124 = global_2.member[_e108].member_3;
            let _e128 = global_2.member[_e108].member_4;
            let _e132 = global_2.member[_e108].member_6;
            let _e134 = ((_e132 & 2u) != 0u);
            let _e137 = ((_e61 * 1f) * vec2<f32>(_e87, _e91));
            phi_3800_ = _e137;
            if !(_e134) {
                phi_3800_ = (round((_e137 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e143 = phi_3800_;
            phi_3806_ = _e143;
            if ((_e132 & 32u) != 0u) {
                phi_3806_ = (_e143 + vec2<f32>(0.5f, 0.5f));
            }
            let _e148 = phi_3806_;
            let _e152 = fma(_e148, _e116, ((vec2<f32>(_e95, _e99) * _e112) * vec2<f32>(-0.25f, -0.25f)));
            phi_3833_ = _e152;
            if _e134 {
                phi_3833_ = (round((_e152 * 8f)) * vec2<f32>(0.125f, 0.125f));
            }
            let _e157 = phi_3833_;
            let _e159 = ((_e132 & 16u) != 0u);
            if _e159 {
                let _e160 = (_e65 * _e116);
                let _e161 = (_e66 * _e116);
                let _e166 = fma(0.5f, log2(max(dot(_e160, _e160), dot(_e161, _e161))), -0.25f);
                let _e168 = (_e128.z - 1f);
                let _e169 = floor(_e166);
                phi_3911_ = u32(min(_e169, _e168));
                phi_3912_ = u32(min((_e169 + 1f), _e168));
                phi_3913_ = _e166;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e176 = phi_3911_;
            let _e178 = phi_3912_;
            let _e180 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e183 = phi_3923_;
                let _e185 = phi_3925_;
                let _e187 = phi_3927_;
                local = _e185;
                local_1 = _e183;
                local_4 = _e185;
                if (_e187 < select(1u, 2u, _e159)) {
                    let _e189 = (_e187 == 0u);
                    let _e190 = select(_e178, _e176, _e189);
                    let _e195 = vec2(f32((1u << u32((_e190 & 31u)))));
                    let _e197 = (_e116 / _e195);
                    let _e199 = vec2<i32>(floor((_e157 / _e195)));
                    let _e213 = i32(clamp(f32(_e199.x), 0f, (fma(round((_e197.x * _e103)), 0.25f, (round((_e197.x * _e95)) * -0.25f)) + round((_e197.x - 1f)))));
                    let _e227 = i32(clamp(f32(_e199.y), 0f, (fma(round((_e197.y * _e107)), 0.25f, (round((_e197.y * _e99)) * -0.25f)) + round((_e197.y - 1f)))));
                    let _e231 = i32(round((f32(_e79) * _e197.x)));
                    switch i32(0u) {
                        default: {
                            if (_e231 != 0i) {
                                phi_4046_ = (_e213 - (_e231 * i32(floor((f32(_e213) / f32(_e231))))));
                                break;
                            } else {
                                phi_4046_ = _e213;
                                break;
                            }
                        }
                    }
                    let _e242 = phi_4046_;
                    let _e246 = i32(round((f32(_e83) * _e197.y)));
                    switch i32(0u) {
                        default: {
                            if (_e246 != 0i) {
                                phi_4115_ = (_e227 - (_e246 * i32(floor((f32(_e227) / f32(_e246))))));
                                break;
                            } else {
                                phi_4115_ = _e227;
                                break;
                            }
                        }
                    }
                    let _e257 = phi_4115_;
                    let _e262 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e242, _e257)) & _e124) + _e120));
                    let _e263 = bitcast<i32>(_e190);
                    let _e268 = textureLoad(global_4, vec3<i32>(_e262.x, _e262.y, _e263).xy, _e263);
                    let _e269 = vec4(_e189);
                    local_2 = select(_e268, _e183, _e269);
                    local_3 = select(_e185, _e268, _e269);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e389 = local_2;
                    phi_3923_ = _e389;
                    let _e392 = local_3;
                    phi_3925_ = _e392;
                    phi_3927_ = (_e187 + 1u);
                }
            }
            if !(_e159) {
                let _e400 = local_4;
                phi_6579_ = _e400;
            } else {
                let _e277 = local;
                let _e279 = local_1;
                phi_6579_ = mix(_e277, _e279, vec4(fract(_e180)));
            }
            let _e282 = phi_6579_;
            phi_6594_ = _e282;
            if ((_e132 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e282.x, _e282.y, _e282.z, select(0f, 1f, ((i32((round((_e282.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e299 = phi_6594_;
            let _e303 = global.member[_e70].member;
            let _e306 = fma(_e299.xyz, _e303.xyz, vec3<f32>(0f, 0f, 0f));
            let _e309 = fma(_e299.w, _e303.w, 0f);
            let _e312 = fma(2.0078433f, step(_e306.x, -0.50392157f), _e306.x);
            let _e318 = fma(2.0078433f, step(_e306.y, -0.50392157f), _e306.y);
            let _e324 = fma(2.0078433f, step(_e306.z, -0.50392157f), _e306.z);
            let _e329 = fma(2.0078433f, step(_e309, -0.50392157f), _e309);
            let _e332 = clamp(fma(-2.0078433f, step(1.5039216f, _e329), _e329), 0f, 1f);
            let _e333 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e312), _e312), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e318), _e318), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e324), _e324), 0f, 1f), _e332);
            let _e343 = vec4<f32>(_e333.x, _e333.y, _e333.z, 0.02745098f);
            let _e347 = global_3.member[_e62].member_4;
            phi_11528_ = _e343;
            if (_e347 > 0u) {
                let _e368 = (f32(((_e347 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e343, vec4<f32>((f32(((_e347 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e347 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e347 >> u32(8u)) & 255u)) * 0.003921569f), _e368), vec4(_e368));
            }
            let _e373 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e332);
            phi_11530_ = _e373;
            phi_11531_ = true;
            break;
        }
    }
    let _e375 = phi_11529_;
    let _e377 = phi_11530_;
    let _e379 = phi_11531_;
    if !(_e379) {
        discard;
    }
    global_9 = _e377;
    global_10 = _e375;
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
