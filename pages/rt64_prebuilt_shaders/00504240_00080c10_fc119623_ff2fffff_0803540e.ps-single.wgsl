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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e57 = global_5;
    let _e58 = global_6;
    let _e59 = global_8;
    switch i32(0u) {
        default: {
            let _e62 = dpdx(_e58);
            let _e63 = dpdy(_e58);
            let _e67 = global_3.member[_e59].member;
            if (_e57.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e72 = global_3.member[_e59].member_2;
            let _e76 = global_1.member[_e72].member_5;
            let _e80 = global_1.member[_e72].member_6;
            let _e84 = global_1.member[_e72].member_7;
            let _e88 = global_1.member[_e72].member_8;
            let _e92 = global_1.member[_e72].member_9;
            let _e96 = global_1.member[_e72].member_10;
            let _e100 = global_1.member[_e72].member_11;
            let _e104 = global_1.member[_e72].member_12;
            let _e105 = global_3.member[_e59].member_2;
            let _e109 = global_2.member[_e105].member;
            let _e113 = global_2.member[_e105].member_1;
            let _e117 = global_2.member[_e105].member_2;
            let _e121 = global_2.member[_e105].member_3;
            let _e125 = global_2.member[_e105].member_4;
            let _e129 = global_2.member[_e105].member_6;
            let _e131 = ((_e129 & 2u) != 0u);
            let _e134 = ((_e58 * 1f) * vec2<f32>(_e84, _e88));
            phi_3800_ = _e134;
            if !(_e131) {
                phi_3800_ = (round((_e134 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e140 = phi_3800_;
            phi_3806_ = _e140;
            if ((_e129 & 32u) != 0u) {
                phi_3806_ = (_e140 + vec2<f32>(0.5f, 0.5f));
            }
            let _e145 = phi_3806_;
            let _e149 = fma(_e145, _e113, ((vec2<f32>(_e92, _e96) * _e109) * vec2<f32>(-0.25f, -0.25f)));
            phi_3833_ = _e149;
            if _e131 {
                phi_3833_ = (round((_e149 * 8f)) * vec2<f32>(0.125f, 0.125f));
            }
            let _e154 = phi_3833_;
            let _e156 = ((_e129 & 16u) != 0u);
            if _e156 {
                let _e157 = (_e62 * _e113);
                let _e158 = (_e63 * _e113);
                let _e163 = fma(0.5f, log2(max(dot(_e157, _e157), dot(_e158, _e158))), -0.25f);
                let _e165 = (_e125.z - 1f);
                let _e166 = floor(_e163);
                phi_3911_ = u32(min(_e166, _e165));
                phi_3912_ = u32(min((_e166 + 1f), _e165));
                phi_3913_ = _e163;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e173 = phi_3911_;
            let _e175 = phi_3912_;
            let _e177 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e180 = phi_3923_;
                let _e182 = phi_3925_;
                let _e184 = phi_3927_;
                local = _e182;
                local_1 = _e180;
                local_4 = _e182;
                if (_e184 < select(1u, 2u, _e156)) {
                    let _e186 = (_e184 == 0u);
                    let _e187 = select(_e175, _e173, _e186);
                    let _e192 = vec2(f32((1u << u32((_e187 & 31u)))));
                    let _e194 = (_e113 / _e192);
                    let _e196 = vec2<i32>(floor((_e154 / _e192)));
                    let _e210 = i32(clamp(f32(_e196.x), 0f, (fma(round((_e194.x * _e100)), 0.25f, (round((_e194.x * _e92)) * -0.25f)) + round((_e194.x - 1f)))));
                    let _e224 = i32(clamp(f32(_e196.y), 0f, (fma(round((_e194.y * _e104)), 0.25f, (round((_e194.y * _e96)) * -0.25f)) + round((_e194.y - 1f)))));
                    let _e228 = i32(round((f32(_e76) * _e194.x)));
                    switch i32(0u) {
                        default: {
                            if (_e228 != 0i) {
                                phi_4046_ = (_e210 - (_e228 * i32(floor((f32(_e210) / f32(_e228))))));
                                break;
                            } else {
                                phi_4046_ = _e210;
                                break;
                            }
                        }
                    }
                    let _e239 = phi_4046_;
                    let _e243 = i32(round((f32(_e80) * _e194.y)));
                    switch i32(0u) {
                        default: {
                            if (_e243 != 0i) {
                                phi_4115_ = (_e224 - (_e243 * i32(floor((f32(_e224) / f32(_e243))))));
                                break;
                            } else {
                                phi_4115_ = _e224;
                                break;
                            }
                        }
                    }
                    let _e254 = phi_4115_;
                    let _e259 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e239, _e254)) & _e121) + _e117));
                    let _e260 = bitcast<i32>(_e187);
                    let _e265 = textureLoad(global_4, vec3<i32>(_e259.x, _e259.y, _e260).xy, _e260);
                    let _e266 = vec4(_e186);
                    local_2 = select(_e265, _e180, _e266);
                    local_3 = select(_e182, _e265, _e266);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e379 = local_2;
                    phi_3923_ = _e379;
                    let _e382 = local_3;
                    phi_3925_ = _e382;
                    phi_3927_ = (_e184 + 1u);
                }
            }
            if !(_e156) {
                let _e390 = local_4;
                phi_6579_ = _e390;
            } else {
                let _e274 = local;
                let _e276 = local_1;
                phi_6579_ = mix(_e274, _e276, vec4(fract(_e177)));
            }
            let _e279 = phi_6579_;
            phi_6594_ = _e279;
            if ((_e129 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e279.x, _e279.y, _e279.z, select(0f, 1f, ((i32((round((_e279.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e296 = phi_6594_;
            let _e300 = global.member[_e67].member;
            let _e303 = fma(_e296.xyz, _e300.xyz, vec3<f32>(0f, 0f, 0f));
            let _e306 = fma(_e296.w, _e300.w, 0f);
            let _e309 = fma(2.0078433f, step(_e303.x, -0.50392157f), _e303.x);
            let _e315 = fma(2.0078433f, step(_e303.y, -0.50392157f), _e303.y);
            let _e321 = fma(2.0078433f, step(_e303.z, -0.50392157f), _e303.z);
            let _e326 = fma(2.0078433f, step(_e306, -0.50392157f), _e306);
            let _e329 = clamp(fma(-2.0078433f, step(1.5039216f, _e326), _e326), 0f, 1f);
            let _e330 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e309), _e309), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e315), _e315), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e321), _e321), 0f, 1f), _e329);
            let _e335 = vec4<f32>(_e330.x, _e330.y, _e330.z, _e329);
            let _e339 = global_3.member[_e59].member_4;
            phi_11533_ = _e335;
            if (_e339 > 0u) {
                let _e360 = (f32(((_e339 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e335, vec4<f32>((f32(((_e339 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e339 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e339 >> u32(8u)) & 255u)) * 0.003921569f), _e360), vec4(_e360));
            }
            let _e365 = phi_11533_;
            phi_11534_ = _e365;
            phi_11535_ = true;
            break;
        }
    }
    let _e367 = phi_11534_;
    let _e369 = phi_11535_;
    if !(_e369) {
        discard;
    }
    global_9 = _e367;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e9 = global_9;
    return _e9;
}
