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
    var phi_4026_: i32;
    var phi_4028_: bool;
    var phi_4046_: i32;
    var phi_4063_: i32;
    var phi_4066_: vec2<i32>;
    var phi_4115_: i32;
    var phi_4254_: i32;
    var phi_4256_: bool;
    var phi_4274_: i32;
    var phi_4291_: i32;
    var phi_4294_: vec2<i32>;
    var local: bool;
    var phi_4343_: i32;
    var phi_4482_: i32;
    var phi_4484_: bool;
    var phi_4502_: i32;
    var phi_4519_: i32;
    var phi_4522_: vec2<i32>;
    var local_1: bool;
    var phi_4571_: i32;
    var phi_4710_: i32;
    var phi_4712_: bool;
    var phi_4730_: i32;
    var phi_4747_: i32;
    var phi_4750_: vec2<i32>;
    var local_2: bool;
    var phi_4799_: i32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6594_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;

    let _e67 = global_5;
    let _e68 = global_6;
    let _e69 = global_7;
    let _e70 = global_8;
    switch i32(0u) {
        default: {
            let _e73 = dpdx(_e68);
            let _e74 = dpdy(_e68);
            let _e78 = global_3.member[_e70].member;
            if (_e67.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e83 = global_3.member[_e70].member_2;
            let _e87 = global_1.member[_e83].member_5;
            let _e91 = global_1.member[_e83].member_6;
            let _e95 = global_1.member[_e83].member_7;
            let _e99 = global_1.member[_e83].member_8;
            let _e103 = global_1.member[_e83].member_9;
            let _e107 = global_1.member[_e83].member_10;
            let _e111 = global_1.member[_e83].member_11;
            let _e115 = global_1.member[_e83].member_12;
            let _e116 = global_3.member[_e70].member_2;
            let _e120 = global_2.member[_e116].member;
            let _e124 = global_2.member[_e116].member_1;
            let _e128 = global_2.member[_e116].member_2;
            let _e132 = global_2.member[_e116].member_3;
            let _e136 = global_2.member[_e116].member_4;
            let _e140 = global_2.member[_e116].member_6;
            let _e145 = ((_e68 * 1f) * vec2<f32>(_e95, _e99));
            phi_3800_ = _e145;
            if !(((_e140 & 2u) != 0u)) {
                phi_3800_ = (round((_e145 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e151 = phi_3800_;
            phi_3806_ = _e151;
            if ((_e140 & 32u) != 0u) {
                phi_3806_ = (_e151 + vec2<f32>(0.5f, 0.5f));
            }
            let _e156 = phi_3806_;
            let _e162 = ((_e140 & 16u) != 0u);
            if _e162 {
                let _e163 = (_e73 * _e124);
                let _e164 = (_e74 * _e124);
                let _e169 = fma(0.5f, log2(max(dot(_e163, _e163), dot(_e164, _e164))), -0.25f);
                let _e171 = (_e136.z - 1f);
                let _e172 = floor(_e169);
                phi_3911_ = u32(min(_e172, _e171));
                phi_3912_ = u32(min((_e172 + 1f), _e171));
                phi_3913_ = _e169;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e179 = phi_3911_;
            let _e181 = phi_3912_;
            let _e183 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e186 = phi_3923_;
                let _e188 = phi_3925_;
                let _e190 = phi_3927_;
                local_3 = _e188;
                local_4 = _e186;
                local_7 = _e188;
                if (_e190 < select(1u, 2u, _e162)) {
                    let _e192 = (_e190 == 0u);
                    let _e193 = select(_e181, _e179, _e192);
                    let _e198 = vec2(f32((1u << u32((_e193 & 31u)))));
                    let _e199 = (fma(_e156, _e124, ((vec2<f32>(_e103, _e107) * _e120) * vec2<f32>(-0.25f, -0.25f))) / _e198);
                    let _e200 = (_e124 / _e198);
                    let _e202 = vec2<i32>(floor(_e199));
                    let _e214 = (fma(round((_e200.x * _e111)), 0.25f, (round((_e200.x * _e103)) * -0.25f)) + round((_e200.x - 1f)));
                    let _e216 = i32(clamp(f32(_e202.x), 0f, _e214));
                    let _e228 = (fma(round((_e200.y * _e115)), 0.25f, (round((_e200.y * _e107)) * -0.25f)) + round((_e200.y - 1f)));
                    let _e231 = vec2<i32>(_e216, i32(clamp(f32(_e202.y), 0f, _e228)));
                    let _e235 = i32(round((f32(_e87) * _e200.x)));
                    let _e236 = (_e235 > 0i);
                    phi_4028_ = false;
                    if _e236 {
                        let _e237 = (_e235 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4026_ = (_e216 - (_e237 * i32(floor((f32(_e216) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4026_ = _e216;
                                    break;
                                }
                            }
                        }
                        let _e248 = phi_4026_;
                        phi_4028_ = (_e248 >= _e235);
                    }
                    let _e251 = phi_4028_;
                    if _e251 {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4063_ = (_e216 - (_e235 * i32(floor((f32(_e216) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4063_ = _e216;
                                    break;
                                }
                            }
                        }
                        let _e277 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e235 - 1i) - _e277), _e231.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4046_ = (_e216 - (_e235 * i32(floor((f32(_e216) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4046_ = _e216;
                                    break;
                                }
                            }
                        }
                        let _e262 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e262, _e231.y);
                    }
                    let _e283 = phi_4066_;
                    let _e287 = i32(round((f32(_e91) * _e200.y)));
                    switch i32(0u) {
                        default: {
                            let _e290 = (_e287 != 0i);
                            local = _e290;
                            local_1 = _e290;
                            local_2 = _e290;
                            if _e290 {
                                phi_4115_ = (_e283.y - (_e287 * i32(floor((f32(_e283.y) / f32(_e287))))));
                                break;
                            } else {
                                phi_4115_ = _e283.y;
                                break;
                            }
                        }
                    }
                    let _e299 = phi_4115_;
                    let _e306 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e283.x, _e299)) & _e132) + _e128));
                    let _e307 = (_e202 + vec2<i32>(0i, 1i));
                    let _e311 = i32(clamp(f32(_e307.x), 0f, _e214));
                    let _e316 = vec2<i32>(_e311, i32(clamp(f32(_e307.y), 0f, _e228)));
                    phi_4256_ = false;
                    if _e236 {
                        let _e317 = (_e235 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e317 != 0i) {
                                    phi_4254_ = (_e311 - (_e317 * i32(floor((f32(_e311) / f32(_e317))))));
                                    break;
                                } else {
                                    phi_4254_ = _e311;
                                    break;
                                }
                            }
                        }
                        let _e328 = phi_4254_;
                        phi_4256_ = (_e328 >= _e235);
                    }
                    let _e331 = phi_4256_;
                    if _e331 {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4291_ = (_e311 - (_e235 * i32(floor((f32(_e311) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4291_ = _e311;
                                    break;
                                }
                            }
                        }
                        let _e357 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e235 - 1i) - _e357), _e316.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4274_ = (_e311 - (_e235 * i32(floor((f32(_e311) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4274_ = _e311;
                                    break;
                                }
                            }
                        }
                        let _e342 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e342, _e316.y);
                    }
                    let _e363 = phi_4294_;
                    switch i32(0u) {
                        default: {
                            let _e367 = local;
                            if _e367 {
                                phi_4343_ = (_e363.y - (_e287 * i32(floor((f32(_e363.y) / f32(_e287))))));
                                break;
                            } else {
                                phi_4343_ = _e363.y;
                                break;
                            }
                        }
                    }
                    let _e376 = phi_4343_;
                    let _e383 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e363.x, _e376)) & _e132) + _e128));
                    let _e384 = (_e202 + vec2<i32>(1i, 0i));
                    let _e388 = i32(clamp(f32(_e384.x), 0f, _e214));
                    let _e393 = vec2<i32>(_e388, i32(clamp(f32(_e384.y), 0f, _e228)));
                    phi_4484_ = false;
                    if _e236 {
                        let _e394 = (_e235 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e394 != 0i) {
                                    phi_4482_ = (_e388 - (_e394 * i32(floor((f32(_e388) / f32(_e394))))));
                                    break;
                                } else {
                                    phi_4482_ = _e388;
                                    break;
                                }
                            }
                        }
                        let _e405 = phi_4482_;
                        phi_4484_ = (_e405 >= _e235);
                    }
                    let _e408 = phi_4484_;
                    if _e408 {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4519_ = (_e388 - (_e235 * i32(floor((f32(_e388) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4519_ = _e388;
                                    break;
                                }
                            }
                        }
                        let _e434 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e235 - 1i) - _e434), _e393.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4502_ = (_e388 - (_e235 * i32(floor((f32(_e388) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4502_ = _e388;
                                    break;
                                }
                            }
                        }
                        let _e419 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e419, _e393.y);
                    }
                    let _e440 = phi_4522_;
                    switch i32(0u) {
                        default: {
                            let _e444 = local_1;
                            if _e444 {
                                phi_4571_ = (_e440.y - (_e287 * i32(floor((f32(_e440.y) / f32(_e287))))));
                                break;
                            } else {
                                phi_4571_ = _e440.y;
                                break;
                            }
                        }
                    }
                    let _e453 = phi_4571_;
                    let _e460 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e440.x, _e453)) & _e132) + _e128));
                    let _e461 = (_e202 + vec2<i32>(1i, 1i));
                    let _e465 = i32(clamp(f32(_e461.x), 0f, _e214));
                    let _e470 = vec2<i32>(_e465, i32(clamp(f32(_e461.y), 0f, _e228)));
                    phi_4712_ = false;
                    if _e236 {
                        let _e471 = (_e235 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e471 != 0i) {
                                    phi_4710_ = (_e465 - (_e471 * i32(floor((f32(_e465) / f32(_e471))))));
                                    break;
                                } else {
                                    phi_4710_ = _e465;
                                    break;
                                }
                            }
                        }
                        let _e482 = phi_4710_;
                        phi_4712_ = (_e482 >= _e235);
                    }
                    let _e485 = phi_4712_;
                    if _e485 {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4747_ = (_e465 - (_e235 * i32(floor((f32(_e465) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4747_ = _e465;
                                    break;
                                }
                            }
                        }
                        let _e511 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e235 - 1i) - _e511), _e470.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e235 != 0i) {
                                    phi_4730_ = (_e465 - (_e235 * i32(floor((f32(_e465) / f32(_e235))))));
                                    break;
                                } else {
                                    phi_4730_ = _e465;
                                    break;
                                }
                            }
                        }
                        let _e496 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e496, _e470.y);
                    }
                    let _e517 = phi_4750_;
                    switch i32(0u) {
                        default: {
                            let _e521 = local_2;
                            if _e521 {
                                phi_4799_ = (_e517.y - (_e287 * i32(floor((f32(_e517.y) / f32(_e287))))));
                                break;
                            } else {
                                phi_4799_ = _e517.y;
                                break;
                            }
                        }
                    }
                    let _e530 = phi_4799_;
                    let _e537 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e517.x, _e530)) & _e132) + _e128));
                    let _e538 = bitcast<i32>(_e193);
                    let _e543 = textureLoad(global_4, vec3<i32>(_e306.x, _e306.y, _e538).xy, _e538);
                    let _e548 = textureLoad(global_4, vec3<i32>(_e383.x, _e383.y, _e538).xy, _e538);
                    let _e553 = textureLoad(global_4, vec3<i32>(_e460.x, _e460.y, _e538).xy, _e538);
                    let _e558 = textureLoad(global_4, vec3<i32>(_e537.x, _e537.y, _e538).xy, _e538);
                    let _e560 = (_e199 - vec2<f32>(_e202));
                    let _e578 = mix((mix(_e543, _e553, vec4(_e560.x)) + ((_e548 - _e543) * _e560.y)), (mix(_e558, _e548, vec4((1f - _e560.x))) + ((_e553 - _e558) * (1f - _e560.y))), vec4(step(1f, (_e560.x + _e560.y))));
                    let _e579 = vec4(_e192);
                    local_5 = select(_e578, _e186, _e579);
                    local_6 = select(_e188, _e578, _e579);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e728 = local_5;
                    phi_3923_ = _e728;
                    let _e731 = local_6;
                    phi_3925_ = _e731;
                    phi_3927_ = (_e190 + 1u);
                }
            }
            if !(_e162) {
                let _e764 = local_7;
                phi_6579_ = _e764;
            } else {
                let _e587 = local_3;
                let _e589 = local_4;
                phi_6579_ = mix(_e587, _e589, vec4(fract(_e183)));
            }
            let _e592 = phi_6579_;
            phi_6594_ = _e592;
            if ((_e140 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e592.x, _e592.y, _e592.z, select(0f, 1f, ((i32((round((_e592.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e609 = phi_6594_;
            let _e613 = global.member[_e78].member_3;
            let _e616 = fma(_e609.xyz, _e69.xyz, vec3<f32>(0f, 0f, 0f));
            let _e618 = fma(0f, 0f, _e609.w);
            let _e620 = fma(2.0078433f, step(_e618, -0.50392157f), _e618);
            let _e625 = fma(2.0078433f, step(_e616.x, -1.0039216f), _e616.x);
            let _e630 = fma(2.0078433f, step(_e616.y, -1.0039216f), _e616.y);
            let _e635 = fma(2.0078433f, step(_e616.z, -1.0039216f), _e616.z);
            let _e641 = fma(_e613.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e625), _e625), fma(-2.0078433f, step(1.0039216f, _e630), _e630), fma(-2.0078433f, step(1.0039216f, _e635), _e635), fma(-2.0078433f, step(1.5039216f, _e620), _e620)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e644 = fma(2.0078433f, step(_e641.x, -0.50392157f), _e641.x);
            let _e650 = fma(2.0078433f, step(_e641.y, -0.50392157f), _e641.y);
            let _e656 = fma(2.0078433f, step(_e641.z, -0.50392157f), _e641.z);
            let _e664 = global.member[_e78].member_4;
            let _e675 = ((((_e664.xyz * _e69.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e644), _e644), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e650), _e650), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e656), _e656), 0f, 1f), f32()).xyz * (1f - _e69.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e679 = vec4<f32>(_e675.x, _e675.y, _e675.z, 1f);
            let _e685 = vec4<f32>(_e679.x, _e679.y, _e679.z, min(0.03137255f, 0.02745098f));
            let _e689 = global_3.member[_e70].member_4;
            phi_11533_ = _e685;
            if (_e689 > 0u) {
                let _e710 = (f32(((_e689 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e685, vec4<f32>((f32(((_e689 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e689 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e689 >> u32(8u)) & 255u)) * 0.003921569f), _e710), vec4(_e710));
            }
            let _e715 = phi_11533_;
            phi_11534_ = _e715;
            phi_11535_ = true;
            break;
        }
    }
    let _e717 = phi_11534_;
    let _e719 = phi_11535_;
    if !(_e719) {
        discard;
    }
    global_9 = _e717;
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
