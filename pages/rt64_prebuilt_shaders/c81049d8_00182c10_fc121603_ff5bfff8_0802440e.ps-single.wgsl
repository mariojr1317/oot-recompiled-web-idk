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
    var phi_3911_: u32;
    var phi_3912_: u32;
    var phi_3913_: f32;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var phi_4046_: i32;
    var phi_4115_: i32;
    var local: bool;
    var phi_4274_: i32;
    var local_1: bool;
    var phi_4343_: i32;
    var local_2: bool;
    var phi_4502_: i32;
    var local_3: bool;
    var phi_4571_: i32;
    var local_4: bool;
    var phi_4730_: i32;
    var local_5: bool;
    var phi_4799_: i32;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_8: vec4<f32>;
    var local_9: vec4<f32>;
    var local_10: vec4<f32>;

    let _e60 = global_5;
    let _e61 = global_6;
    let _e62 = global_7;
    let _e63 = global_8;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e61);
            let _e67 = dpdy(_e61);
            let _e71 = global_3.member[_e63].member;
            if (_e60.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e76 = global_3.member[_e63].member_2;
            let _e80 = global_1.member[_e76].member_5;
            let _e84 = global_1.member[_e76].member_6;
            let _e88 = global_1.member[_e76].member_7;
            let _e92 = global_1.member[_e76].member_8;
            let _e96 = global_1.member[_e76].member_9;
            let _e100 = global_1.member[_e76].member_10;
            let _e104 = global_1.member[_e76].member_11;
            let _e105 = global_3.member[_e63].member_2;
            let _e109 = global_2.member[_e105].member;
            let _e113 = global_2.member[_e105].member_1;
            let _e117 = global_2.member[_e105].member_2;
            let _e121 = global_2.member[_e105].member_3;
            let _e125 = global_2.member[_e105].member_4;
            let _e129 = global_2.member[_e105].member_6;
            let _e134 = ((_e61 * 1f) * vec2<f32>(_e88, _e92));
            phi_3800_ = _e134;
            if !(((_e129 & 2u) != 0u)) {
                phi_3800_ = (round((_e134 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e140 = phi_3800_;
            phi_3806_ = _e140;
            if ((_e129 & 32u) != 0u) {
                phi_3806_ = (_e140 + vec2<f32>(0.5f, 0.5f));
            }
            let _e145 = phi_3806_;
            let _e151 = ((_e129 & 16u) != 0u);
            if _e151 {
                let _e152 = (_e66 * _e113);
                let _e153 = (_e67 * _e113);
                let _e158 = fma(0.5f, log2(max(dot(_e152, _e152), dot(_e153, _e153))), -0.25f);
                let _e160 = (_e125.z - 1f);
                let _e161 = floor(_e158);
                phi_3911_ = u32(min(_e161, _e160));
                phi_3912_ = u32(min((_e161 + 1f), _e160));
                phi_3913_ = _e158;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e168 = phi_3911_;
            let _e170 = phi_3912_;
            let _e172 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e175 = phi_3923_;
                let _e177 = phi_3925_;
                let _e179 = phi_3927_;
                local_6 = _e177;
                local_7 = _e175;
                local_10 = _e177;
                if (_e179 < select(1u, 2u, _e151)) {
                    let _e181 = (_e179 == 0u);
                    let _e182 = select(_e170, _e168, _e181);
                    let _e187 = vec2(f32((1u << u32((_e182 & 31u)))));
                    let _e188 = (fma(_e145, _e113, ((vec2<f32>(_e96, _e100) * _e109) * vec2<f32>(-0.25f, -0.25f))) / _e187);
                    let _e189 = (_e113 / _e187);
                    let _e191 = vec2<i32>(floor(_e188));
                    let _e203 = (fma(round((_e189.x * _e104)), 0.25f, (round((_e189.x * _e96)) * -0.25f)) + round((_e189.x - 1f)));
                    let _e205 = i32(clamp(f32(_e191.x), 0f, _e203));
                    let _e209 = i32(round((f32(_e80) * _e189.x)));
                    switch i32(0u) {
                        default: {
                            let _e211 = (_e209 != 0i);
                            local = _e211;
                            local_2 = _e211;
                            local_4 = _e211;
                            if _e211 {
                                phi_4046_ = (_e205 - (_e209 * i32(floor((f32(_e205) / f32(_e209))))));
                                break;
                            } else {
                                phi_4046_ = _e205;
                                break;
                            }
                        }
                    }
                    let _e220 = phi_4046_;
                    let _e225 = i32(round((f32(_e84) * _e189.y)));
                    switch i32(0u) {
                        default: {
                            let _e228 = (_e225 != 0i);
                            local_1 = _e228;
                            local_3 = _e228;
                            local_5 = _e228;
                            if _e228 {
                                phi_4115_ = (_e191.y - (_e225 * i32(floor((f32(_e191.y) / f32(_e225))))));
                                break;
                            } else {
                                phi_4115_ = _e191.y;
                                break;
                            }
                        }
                    }
                    let _e237 = phi_4115_;
                    let _e242 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e220, _e237)) & _e121) + _e117));
                    let _e243 = (_e191 + vec2<i32>(0i, 1i));
                    let _e247 = i32(clamp(f32(_e243.x), 0f, _e203));
                    switch i32(0u) {
                        default: {
                            let _e250 = local;
                            if _e250 {
                                phi_4274_ = (_e247 - (_e209 * i32(floor((f32(_e247) / f32(_e209))))));
                                break;
                            } else {
                                phi_4274_ = _e247;
                                break;
                            }
                        }
                    }
                    let _e259 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e263 = local_1;
                            if _e263 {
                                phi_4343_ = (_e243.y - (_e225 * i32(floor((f32(_e243.y) / f32(_e225))))));
                                break;
                            } else {
                                phi_4343_ = _e243.y;
                                break;
                            }
                        }
                    }
                    let _e272 = phi_4343_;
                    let _e277 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e259, _e272)) & _e121) + _e117));
                    let _e278 = (_e191 + vec2<i32>(1i, 0i));
                    let _e282 = i32(clamp(f32(_e278.x), 0f, _e203));
                    switch i32(0u) {
                        default: {
                            let _e285 = local_2;
                            if _e285 {
                                phi_4502_ = (_e282 - (_e209 * i32(floor((f32(_e282) / f32(_e209))))));
                                break;
                            } else {
                                phi_4502_ = _e282;
                                break;
                            }
                        }
                    }
                    let _e294 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e298 = local_3;
                            if _e298 {
                                phi_4571_ = (_e278.y - (_e225 * i32(floor((f32(_e278.y) / f32(_e225))))));
                                break;
                            } else {
                                phi_4571_ = _e278.y;
                                break;
                            }
                        }
                    }
                    let _e307 = phi_4571_;
                    let _e312 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e294, _e307)) & _e121) + _e117));
                    let _e313 = (_e191 + vec2<i32>(1i, 1i));
                    let _e317 = i32(clamp(f32(_e313.x), 0f, _e203));
                    switch i32(0u) {
                        default: {
                            let _e320 = local_4;
                            if _e320 {
                                phi_4730_ = (_e317 - (_e209 * i32(floor((f32(_e317) / f32(_e209))))));
                                break;
                            } else {
                                phi_4730_ = _e317;
                                break;
                            }
                        }
                    }
                    let _e329 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e333 = local_5;
                            if _e333 {
                                phi_4799_ = (_e313.y - (_e225 * i32(floor((f32(_e313.y) / f32(_e225))))));
                                break;
                            } else {
                                phi_4799_ = _e313.y;
                                break;
                            }
                        }
                    }
                    let _e342 = phi_4799_;
                    let _e347 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e329, _e342)) & _e121) + _e117));
                    let _e348 = bitcast<i32>(_e182);
                    let _e353 = textureLoad(global_4, vec3<i32>(_e242.x, _e242.y, _e348).xy, _e348);
                    let _e358 = textureLoad(global_4, vec3<i32>(_e277.x, _e277.y, _e348).xy, _e348);
                    let _e363 = textureLoad(global_4, vec3<i32>(_e312.x, _e312.y, _e348).xy, _e348);
                    let _e368 = textureLoad(global_4, vec3<i32>(_e347.x, _e347.y, _e348).xy, _e348);
                    let _e370 = (_e188 - vec2<f32>(_e191));
                    let _e388 = mix((mix(_e353, _e363, vec4(_e370.x)) + ((_e358 - _e353) * _e370.y)), (mix(_e368, _e358, vec4((1f - _e370.x))) + ((_e363 - _e368) * (1f - _e370.y))), vec4(step(1f, (_e370.x + _e370.y))));
                    let _e389 = vec4(_e181);
                    local_8 = select(_e388, _e175, _e389);
                    local_9 = select(_e177, _e388, _e389);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e549 = local_8;
                    phi_3923_ = _e549;
                    let _e552 = local_9;
                    phi_3925_ = _e552;
                    phi_3927_ = (_e179 + 1u);
                }
            }
            if !(_e151) {
                let _e572 = local_10;
                phi_6579_ = _e572;
            } else {
                let _e397 = local_6;
                let _e399 = local_7;
                phi_6579_ = mix(_e397, _e399, vec4(fract(_e172)));
            }
            let _e402 = phi_6579_;
            phi_6594_ = _e402;
            if ((_e129 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e402.x, _e402.y, _e402.z, select(0f, 1f, ((i32((round((_e402.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e419 = phi_6594_;
            let _e423 = global.member[_e71].member;
            let _e428 = global.member[_e71].member_1[0i];
            let _e431 = fma(_e419.xyz, _e62.xyz, vec3<f32>(0f, 0f, 0f));
            let _e434 = fma(_e419.w, _e423.w, 0f);
            let _e436 = fma(2.0078433f, step(_e434, -0.50392157f), _e434);
            let _e438 = fma(-2.0078433f, step(1.5039216f, _e436), _e436);
            let _e441 = fma(2.0078433f, step(_e431.x, -0.50392157f), _e431.x);
            let _e446 = fma(2.0078433f, step(_e431.y, -0.50392157f), _e431.y);
            let _e451 = fma(2.0078433f, step(_e431.z, -0.50392157f), _e431.z);
            let _e457 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e441), _e441), fma(-2.0078433f, step(1.5039216f, _e446), _e446), fma(-2.0078433f, step(1.5039216f, _e451), _e451), _e438).xyz, _e423.xyz, vec3<f32>(0f, 0f, 0f));
            let _e458 = fma(_e419.w, _e428, _e438);
            let _e461 = fma(2.0078433f, step(_e457.x, -0.50392157f), _e457.x);
            let _e467 = fma(2.0078433f, step(_e457.y, -0.50392157f), _e457.y);
            let _e473 = fma(2.0078433f, step(_e457.z, -0.50392157f), _e457.z);
            let _e478 = fma(2.0078433f, step(_e458, -0.50392157f), _e458);
            let _e482 = clamp(fma(-2.0078433f, step(1.5039216f, _e478), _e478), 0f, 1f);
            let _e486 = global.member[_e71].member_4;
            let _e497 = ((((_e486.xyz * _e62.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e461), _e461), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e467), _e467), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e473), _e473), 0f, 1f), _e478).xyz * (1f - _e62.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e501 = vec4<f32>(_e497.x, _e497.y, _e497.z, _e482);
            let _e506 = vec4<f32>(_e501.x, _e501.y, _e501.z, _e482);
            let _e510 = global_3.member[_e63].member_4;
            phi_11533_ = _e506;
            if (_e510 > 0u) {
                let _e531 = (f32(((_e510 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e506, vec4<f32>((f32(((_e510 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e510 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e510 >> u32(8u)) & 255u)) * 0.003921569f), _e531), vec4(_e531));
            }
            let _e536 = phi_11533_;
            phi_11534_ = _e536;
            phi_11535_ = true;
            break;
        }
    }
    let _e538 = phi_11534_;
    let _e540 = phi_11535_;
    if !(_e540) {
        discard;
    }
    global_9 = _e538;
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
