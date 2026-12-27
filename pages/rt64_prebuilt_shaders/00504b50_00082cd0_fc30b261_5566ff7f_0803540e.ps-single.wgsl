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

    let _e59 = global_5;
    let _e60 = global_6;
    let _e61 = global_8;
    switch i32(0u) {
        default: {
            let _e64 = dpdx(_e60);
            let _e65 = dpdy(_e60);
            let _e69 = global_3.member[_e61].member;
            if (_e59.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e74 = global_3.member[_e61].member_2;
            let _e78 = global_1.member[_e74].member_5;
            let _e82 = global_1.member[_e74].member_6;
            let _e86 = global_1.member[_e74].member_7;
            let _e90 = global_1.member[_e74].member_8;
            let _e94 = global_1.member[_e74].member_9;
            let _e98 = global_1.member[_e74].member_10;
            let _e102 = global_1.member[_e74].member_11;
            let _e106 = global_1.member[_e74].member_12;
            let _e107 = global_3.member[_e61].member_2;
            let _e111 = global_2.member[_e107].member;
            let _e115 = global_2.member[_e107].member_1;
            let _e119 = global_2.member[_e107].member_2;
            let _e123 = global_2.member[_e107].member_3;
            let _e127 = global_2.member[_e107].member_4;
            let _e131 = global_2.member[_e107].member_6;
            let _e136 = ((_e60 * 1f) * vec2<f32>(_e86, _e90));
            phi_3800_ = _e136;
            if !(((_e131 & 2u) != 0u)) {
                phi_3800_ = (round((_e136 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e142 = phi_3800_;
            phi_3806_ = _e142;
            if ((_e131 & 32u) != 0u) {
                phi_3806_ = (_e142 + vec2<f32>(0.5f, 0.5f));
            }
            let _e147 = phi_3806_;
            let _e153 = ((_e131 & 16u) != 0u);
            if _e153 {
                let _e154 = (_e64 * _e115);
                let _e155 = (_e65 * _e115);
                let _e160 = fma(0.5f, log2(max(dot(_e154, _e154), dot(_e155, _e155))), -0.25f);
                let _e162 = (_e127.z - 1f);
                let _e163 = floor(_e160);
                phi_3911_ = u32(min(_e163, _e162));
                phi_3912_ = u32(min((_e163 + 1f), _e162));
                phi_3913_ = _e160;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e170 = phi_3911_;
            let _e172 = phi_3912_;
            let _e174 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e177 = phi_3923_;
                let _e179 = phi_3925_;
                let _e181 = phi_3927_;
                local_6 = _e179;
                local_7 = _e177;
                local_10 = _e179;
                if (_e181 < select(1u, 2u, _e153)) {
                    let _e183 = (_e181 == 0u);
                    let _e184 = select(_e172, _e170, _e183);
                    let _e189 = vec2(f32((1u << u32((_e184 & 31u)))));
                    let _e190 = (fma(_e147, _e115, ((vec2<f32>(_e94, _e98) * _e111) * vec2<f32>(-0.25f, -0.25f))) / _e189);
                    let _e191 = (_e115 / _e189);
                    let _e193 = vec2<i32>(floor(_e190));
                    let _e205 = (fma(round((_e191.x * _e102)), 0.25f, (round((_e191.x * _e94)) * -0.25f)) + round((_e191.x - 1f)));
                    let _e207 = i32(clamp(f32(_e193.x), 0f, _e205));
                    let _e219 = (fma(round((_e191.y * _e106)), 0.25f, (round((_e191.y * _e98)) * -0.25f)) + round((_e191.y - 1f)));
                    let _e221 = i32(clamp(f32(_e193.y), 0f, _e219));
                    let _e225 = i32(round((f32(_e78) * _e191.x)));
                    switch i32(0u) {
                        default: {
                            let _e227 = (_e225 != 0i);
                            local = _e227;
                            local_2 = _e227;
                            local_4 = _e227;
                            if _e227 {
                                phi_4046_ = (_e207 - (_e225 * i32(floor((f32(_e207) / f32(_e225))))));
                                break;
                            } else {
                                phi_4046_ = _e207;
                                break;
                            }
                        }
                    }
                    let _e236 = phi_4046_;
                    let _e240 = i32(round((f32(_e82) * _e191.y)));
                    switch i32(0u) {
                        default: {
                            let _e242 = (_e240 != 0i);
                            local_1 = _e242;
                            local_3 = _e242;
                            local_5 = _e242;
                            if _e242 {
                                phi_4115_ = (_e221 - (_e240 * i32(floor((f32(_e221) / f32(_e240))))));
                                break;
                            } else {
                                phi_4115_ = _e221;
                                break;
                            }
                        }
                    }
                    let _e251 = phi_4115_;
                    let _e256 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e236, _e251)) & _e123) + _e119));
                    let _e257 = (_e193 + vec2<i32>(0i, 1i));
                    let _e261 = i32(clamp(f32(_e257.x), 0f, _e205));
                    let _e265 = i32(clamp(f32(_e257.y), 0f, _e219));
                    switch i32(0u) {
                        default: {
                            let _e268 = local;
                            if _e268 {
                                phi_4274_ = (_e261 - (_e225 * i32(floor((f32(_e261) / f32(_e225))))));
                                break;
                            } else {
                                phi_4274_ = _e261;
                                break;
                            }
                        }
                    }
                    let _e277 = phi_4274_;
                    switch i32(0u) {
                        default: {
                            let _e280 = local_1;
                            if _e280 {
                                phi_4343_ = (_e265 - (_e240 * i32(floor((f32(_e265) / f32(_e240))))));
                                break;
                            } else {
                                phi_4343_ = _e265;
                                break;
                            }
                        }
                    }
                    let _e289 = phi_4343_;
                    let _e294 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e277, _e289)) & _e123) + _e119));
                    let _e295 = (_e193 + vec2<i32>(1i, 0i));
                    let _e299 = i32(clamp(f32(_e295.x), 0f, _e205));
                    let _e303 = i32(clamp(f32(_e295.y), 0f, _e219));
                    switch i32(0u) {
                        default: {
                            let _e306 = local_2;
                            if _e306 {
                                phi_4502_ = (_e299 - (_e225 * i32(floor((f32(_e299) / f32(_e225))))));
                                break;
                            } else {
                                phi_4502_ = _e299;
                                break;
                            }
                        }
                    }
                    let _e315 = phi_4502_;
                    switch i32(0u) {
                        default: {
                            let _e318 = local_3;
                            if _e318 {
                                phi_4571_ = (_e303 - (_e240 * i32(floor((f32(_e303) / f32(_e240))))));
                                break;
                            } else {
                                phi_4571_ = _e303;
                                break;
                            }
                        }
                    }
                    let _e327 = phi_4571_;
                    let _e332 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e315, _e327)) & _e123) + _e119));
                    let _e333 = (_e193 + vec2<i32>(1i, 1i));
                    let _e337 = i32(clamp(f32(_e333.x), 0f, _e205));
                    let _e341 = i32(clamp(f32(_e333.y), 0f, _e219));
                    switch i32(0u) {
                        default: {
                            let _e344 = local_4;
                            if _e344 {
                                phi_4730_ = (_e337 - (_e225 * i32(floor((f32(_e337) / f32(_e225))))));
                                break;
                            } else {
                                phi_4730_ = _e337;
                                break;
                            }
                        }
                    }
                    let _e353 = phi_4730_;
                    switch i32(0u) {
                        default: {
                            let _e356 = local_5;
                            if _e356 {
                                phi_4799_ = (_e341 - (_e240 * i32(floor((f32(_e341) / f32(_e240))))));
                                break;
                            } else {
                                phi_4799_ = _e341;
                                break;
                            }
                        }
                    }
                    let _e365 = phi_4799_;
                    let _e370 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e353, _e365)) & _e123) + _e119));
                    let _e371 = bitcast<i32>(_e184);
                    let _e376 = textureLoad(global_4, vec3<i32>(_e256.x, _e256.y, _e371).xy, _e371);
                    let _e381 = textureLoad(global_4, vec3<i32>(_e294.x, _e294.y, _e371).xy, _e371);
                    let _e386 = textureLoad(global_4, vec3<i32>(_e332.x, _e332.y, _e371).xy, _e371);
                    let _e391 = textureLoad(global_4, vec3<i32>(_e370.x, _e370.y, _e371).xy, _e371);
                    let _e393 = (_e190 - vec2<f32>(_e193));
                    let _e411 = mix((mix(_e376, _e386, vec4(_e393.x)) + ((_e381 - _e376) * _e393.y)), (mix(_e391, _e381, vec4((1f - _e393.x))) + ((_e386 - _e391) * (1f - _e393.y))), vec4(step(1f, (_e393.x + _e393.y))));
                    let _e412 = vec4(_e183);
                    local_8 = select(_e411, _e177, _e412);
                    local_9 = select(_e179, _e411, _e412);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e530 = local_8;
                    phi_3923_ = _e530;
                    let _e533 = local_9;
                    phi_3925_ = _e533;
                    phi_3927_ = (_e181 + 1u);
                }
            }
            if !(_e153) {
                let _e553 = local_10;
                phi_6579_ = _e553;
            } else {
                let _e420 = local_6;
                let _e422 = local_7;
                phi_6579_ = mix(_e420, _e422, vec4(fract(_e174)));
            }
            let _e425 = phi_6579_;
            phi_6594_ = _e425;
            if ((_e131 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e425.x, _e425.y, _e425.z, select(0f, 1f, ((i32((round((_e425.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e442 = phi_6594_;
            let _e446 = global.member[_e69].member;
            let _e450 = global.member[_e69].member_3;
            let _e452 = _e450.xyz;
            let _e455 = fma((_e446.xyz - _e452), _e442.xyz, _e452);
            let _e458 = fma(_e446.w, _e442.w, 0f);
            let _e461 = fma(2.0078433f, step(_e455.x, -0.50392157f), _e455.x);
            let _e467 = fma(2.0078433f, step(_e455.y, -0.50392157f), _e455.y);
            let _e473 = fma(2.0078433f, step(_e455.z, -0.50392157f), _e455.z);
            let _e478 = fma(2.0078433f, step(_e458, -0.50392157f), _e458);
            let _e481 = clamp(fma(-2.0078433f, step(1.5039216f, _e478), _e478), 0f, 1f);
            let _e482 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e461), _e461), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e467), _e467), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e473), _e473), 0f, 1f), _e481);
            let _e487 = vec4<f32>(_e482.x, _e482.y, _e482.z, _e481);
            let _e491 = global_3.member[_e61].member_4;
            phi_11533_ = _e487;
            if (_e491 > 0u) {
                let _e512 = (f32(((_e491 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e487, vec4<f32>((f32(((_e491 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e491 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e491 >> u32(8u)) & 255u)) * 0.003921569f), _e512), vec4(_e512));
            }
            let _e517 = phi_11533_;
            phi_11534_ = _e517;
            phi_11535_ = true;
            break;
        }
    }
    let _e519 = phi_11534_;
    let _e521 = phi_11535_;
    if !(_e521) {
        discard;
    }
    global_9 = _e519;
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
