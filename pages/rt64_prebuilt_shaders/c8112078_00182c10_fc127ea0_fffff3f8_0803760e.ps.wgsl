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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;

    let _e69 = global_5;
    let _e70 = global_6;
    let _e71 = global_7;
    let _e72 = global_8;
    switch i32(0u) {
        default: {
            let _e75 = dpdx(_e70);
            let _e76 = dpdy(_e70);
            let _e80 = global_3.member[_e72].member;
            if (_e69.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e85 = global_3.member[_e72].member_2;
            let _e89 = global_1.member[_e85].member_5;
            let _e93 = global_1.member[_e85].member_6;
            let _e97 = global_1.member[_e85].member_7;
            let _e101 = global_1.member[_e85].member_8;
            let _e105 = global_1.member[_e85].member_9;
            let _e109 = global_1.member[_e85].member_10;
            let _e113 = global_1.member[_e85].member_11;
            let _e117 = global_1.member[_e85].member_12;
            let _e118 = global_3.member[_e72].member_2;
            let _e122 = global_2.member[_e118].member;
            let _e126 = global_2.member[_e118].member_1;
            let _e130 = global_2.member[_e118].member_2;
            let _e134 = global_2.member[_e118].member_3;
            let _e138 = global_2.member[_e118].member_4;
            let _e142 = global_2.member[_e118].member_6;
            let _e147 = ((_e70 * 1f) * vec2<f32>(_e97, _e101));
            phi_3800_ = _e147;
            if !(((_e142 & 2u) != 0u)) {
                phi_3800_ = (round((_e147 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e153 = phi_3800_;
            phi_3806_ = _e153;
            if ((_e142 & 32u) != 0u) {
                phi_3806_ = (_e153 + vec2<f32>(0.5f, 0.5f));
            }
            let _e158 = phi_3806_;
            let _e164 = ((_e142 & 16u) != 0u);
            if _e164 {
                let _e165 = (_e75 * _e126);
                let _e166 = (_e76 * _e126);
                let _e171 = fma(0.5f, log2(max(dot(_e165, _e165), dot(_e166, _e166))), -0.25f);
                let _e173 = (_e138.z - 1f);
                let _e174 = floor(_e171);
                phi_3911_ = u32(min(_e174, _e173));
                phi_3912_ = u32(min((_e174 + 1f), _e173));
                phi_3913_ = _e171;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e181 = phi_3911_;
            let _e183 = phi_3912_;
            let _e185 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e188 = phi_3923_;
                let _e190 = phi_3925_;
                let _e192 = phi_3927_;
                local_3 = _e190;
                local_4 = _e188;
                local_7 = _e190;
                if (_e192 < select(1u, 2u, _e164)) {
                    let _e194 = (_e192 == 0u);
                    let _e195 = select(_e183, _e181, _e194);
                    let _e200 = vec2(f32((1u << u32((_e195 & 31u)))));
                    let _e201 = (fma(_e158, _e126, ((vec2<f32>(_e105, _e109) * _e122) * vec2<f32>(-0.25f, -0.25f))) / _e200);
                    let _e202 = (_e126 / _e200);
                    let _e204 = vec2<i32>(floor(_e201));
                    let _e216 = (fma(round((_e202.x * _e113)), 0.25f, (round((_e202.x * _e105)) * -0.25f)) + round((_e202.x - 1f)));
                    let _e218 = i32(clamp(f32(_e204.x), 0f, _e216));
                    let _e230 = (fma(round((_e202.y * _e117)), 0.25f, (round((_e202.y * _e109)) * -0.25f)) + round((_e202.y - 1f)));
                    let _e233 = vec2<i32>(_e218, i32(clamp(f32(_e204.y), 0f, _e230)));
                    let _e237 = i32(round((f32(_e89) * _e202.x)));
                    let _e238 = (_e237 > 0i);
                    phi_4028_ = false;
                    if _e238 {
                        let _e239 = (_e237 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e239 != 0i) {
                                    phi_4026_ = (_e218 - (_e239 * i32(floor((f32(_e218) / f32(_e239))))));
                                    break;
                                } else {
                                    phi_4026_ = _e218;
                                    break;
                                }
                            }
                        }
                        let _e250 = phi_4026_;
                        phi_4028_ = (_e250 >= _e237);
                    }
                    let _e253 = phi_4028_;
                    if _e253 {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4063_ = (_e218 - (_e237 * i32(floor((f32(_e218) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4063_ = _e218;
                                    break;
                                }
                            }
                        }
                        let _e279 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e237 - 1i) - _e279), _e233.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4046_ = (_e218 - (_e237 * i32(floor((f32(_e218) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4046_ = _e218;
                                    break;
                                }
                            }
                        }
                        let _e264 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e264, _e233.y);
                    }
                    let _e285 = phi_4066_;
                    let _e289 = i32(round((f32(_e93) * _e202.y)));
                    switch i32(0u) {
                        default: {
                            let _e292 = (_e289 != 0i);
                            local = _e292;
                            local_1 = _e292;
                            local_2 = _e292;
                            if _e292 {
                                phi_4115_ = (_e285.y - (_e289 * i32(floor((f32(_e285.y) / f32(_e289))))));
                                break;
                            } else {
                                phi_4115_ = _e285.y;
                                break;
                            }
                        }
                    }
                    let _e301 = phi_4115_;
                    let _e308 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e285.x, _e301)) & _e134) + _e130));
                    let _e309 = (_e204 + vec2<i32>(0i, 1i));
                    let _e313 = i32(clamp(f32(_e309.x), 0f, _e216));
                    let _e318 = vec2<i32>(_e313, i32(clamp(f32(_e309.y), 0f, _e230)));
                    phi_4256_ = false;
                    if _e238 {
                        let _e319 = (_e237 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e319 != 0i) {
                                    phi_4254_ = (_e313 - (_e319 * i32(floor((f32(_e313) / f32(_e319))))));
                                    break;
                                } else {
                                    phi_4254_ = _e313;
                                    break;
                                }
                            }
                        }
                        let _e330 = phi_4254_;
                        phi_4256_ = (_e330 >= _e237);
                    }
                    let _e333 = phi_4256_;
                    if _e333 {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4291_ = (_e313 - (_e237 * i32(floor((f32(_e313) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4291_ = _e313;
                                    break;
                                }
                            }
                        }
                        let _e359 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e237 - 1i) - _e359), _e318.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4274_ = (_e313 - (_e237 * i32(floor((f32(_e313) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4274_ = _e313;
                                    break;
                                }
                            }
                        }
                        let _e344 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e344, _e318.y);
                    }
                    let _e365 = phi_4294_;
                    switch i32(0u) {
                        default: {
                            let _e369 = local;
                            if _e369 {
                                phi_4343_ = (_e365.y - (_e289 * i32(floor((f32(_e365.y) / f32(_e289))))));
                                break;
                            } else {
                                phi_4343_ = _e365.y;
                                break;
                            }
                        }
                    }
                    let _e378 = phi_4343_;
                    let _e385 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e365.x, _e378)) & _e134) + _e130));
                    let _e386 = (_e204 + vec2<i32>(1i, 0i));
                    let _e390 = i32(clamp(f32(_e386.x), 0f, _e216));
                    let _e395 = vec2<i32>(_e390, i32(clamp(f32(_e386.y), 0f, _e230)));
                    phi_4484_ = false;
                    if _e238 {
                        let _e396 = (_e237 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e396 != 0i) {
                                    phi_4482_ = (_e390 - (_e396 * i32(floor((f32(_e390) / f32(_e396))))));
                                    break;
                                } else {
                                    phi_4482_ = _e390;
                                    break;
                                }
                            }
                        }
                        let _e407 = phi_4482_;
                        phi_4484_ = (_e407 >= _e237);
                    }
                    let _e410 = phi_4484_;
                    if _e410 {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4519_ = (_e390 - (_e237 * i32(floor((f32(_e390) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4519_ = _e390;
                                    break;
                                }
                            }
                        }
                        let _e436 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e237 - 1i) - _e436), _e395.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4502_ = (_e390 - (_e237 * i32(floor((f32(_e390) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4502_ = _e390;
                                    break;
                                }
                            }
                        }
                        let _e421 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e421, _e395.y);
                    }
                    let _e442 = phi_4522_;
                    switch i32(0u) {
                        default: {
                            let _e446 = local_1;
                            if _e446 {
                                phi_4571_ = (_e442.y - (_e289 * i32(floor((f32(_e442.y) / f32(_e289))))));
                                break;
                            } else {
                                phi_4571_ = _e442.y;
                                break;
                            }
                        }
                    }
                    let _e455 = phi_4571_;
                    let _e462 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e442.x, _e455)) & _e134) + _e130));
                    let _e463 = (_e204 + vec2<i32>(1i, 1i));
                    let _e467 = i32(clamp(f32(_e463.x), 0f, _e216));
                    let _e472 = vec2<i32>(_e467, i32(clamp(f32(_e463.y), 0f, _e230)));
                    phi_4712_ = false;
                    if _e238 {
                        let _e473 = (_e237 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e473 != 0i) {
                                    phi_4710_ = (_e467 - (_e473 * i32(floor((f32(_e467) / f32(_e473))))));
                                    break;
                                } else {
                                    phi_4710_ = _e467;
                                    break;
                                }
                            }
                        }
                        let _e484 = phi_4710_;
                        phi_4712_ = (_e484 >= _e237);
                    }
                    let _e487 = phi_4712_;
                    if _e487 {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4747_ = (_e467 - (_e237 * i32(floor((f32(_e467) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4747_ = _e467;
                                    break;
                                }
                            }
                        }
                        let _e513 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e237 - 1i) - _e513), _e472.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e237 != 0i) {
                                    phi_4730_ = (_e467 - (_e237 * i32(floor((f32(_e467) / f32(_e237))))));
                                    break;
                                } else {
                                    phi_4730_ = _e467;
                                    break;
                                }
                            }
                        }
                        let _e498 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e498, _e472.y);
                    }
                    let _e519 = phi_4750_;
                    switch i32(0u) {
                        default: {
                            let _e523 = local_2;
                            if _e523 {
                                phi_4799_ = (_e519.y - (_e289 * i32(floor((f32(_e519.y) / f32(_e289))))));
                                break;
                            } else {
                                phi_4799_ = _e519.y;
                                break;
                            }
                        }
                    }
                    let _e532 = phi_4799_;
                    let _e539 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e519.x, _e532)) & _e134) + _e130));
                    let _e540 = bitcast<i32>(_e195);
                    let _e545 = textureLoad(global_4, vec3<i32>(_e308.x, _e308.y, _e540).xy, _e540);
                    let _e550 = textureLoad(global_4, vec3<i32>(_e385.x, _e385.y, _e540).xy, _e540);
                    let _e555 = textureLoad(global_4, vec3<i32>(_e462.x, _e462.y, _e540).xy, _e540);
                    let _e560 = textureLoad(global_4, vec3<i32>(_e539.x, _e539.y, _e540).xy, _e540);
                    let _e562 = (_e201 - vec2<f32>(_e204));
                    let _e580 = mix((mix(_e545, _e555, vec4(_e562.x)) + ((_e550 - _e545) * _e562.y)), (mix(_e560, _e550, vec4((1f - _e562.x))) + ((_e555 - _e560) * (1f - _e562.y))), vec4(step(1f, (_e562.x + _e562.y))));
                    let _e581 = vec4(_e194);
                    local_5 = select(_e580, _e188, _e581);
                    local_6 = select(_e190, _e580, _e581);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e732 = local_5;
                    phi_3923_ = _e732;
                    let _e735 = local_6;
                    phi_3925_ = _e735;
                    phi_3927_ = (_e192 + 1u);
                }
            }
            if !(_e164) {
                let _e768 = local_7;
                phi_6579_ = _e768;
            } else {
                let _e589 = local_3;
                let _e591 = local_4;
                phi_6579_ = mix(_e589, _e591, vec4(fract(_e185)));
            }
            let _e594 = phi_6579_;
            phi_6594_ = _e594;
            if ((_e142 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e594.x, _e594.y, _e594.z, select(0f, 1f, ((i32((round((_e594.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e611 = phi_6594_;
            let _e615 = global.member[_e80].member_3;
            let _e618 = fma(_e611.xyz, _e71.xyz, vec3<f32>(0f, 0f, 0f));
            let _e620 = fma(0f, 0f, _e611.w);
            let _e622 = fma(2.0078433f, step(_e620, -0.50392157f), _e620);
            let _e627 = fma(2.0078433f, step(_e618.x, -1.0039216f), _e618.x);
            let _e632 = fma(2.0078433f, step(_e618.y, -1.0039216f), _e618.y);
            let _e637 = fma(2.0078433f, step(_e618.z, -1.0039216f), _e618.z);
            let _e643 = fma(_e615.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e627), _e627), fma(-2.0078433f, step(1.0039216f, _e632), _e632), fma(-2.0078433f, step(1.0039216f, _e637), _e637), fma(-2.0078433f, step(1.5039216f, _e622), _e622)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e646 = fma(2.0078433f, step(_e643.x, -0.50392157f), _e643.x);
            let _e652 = fma(2.0078433f, step(_e643.y, -0.50392157f), _e643.y);
            let _e658 = fma(2.0078433f, step(_e643.z, -0.50392157f), _e643.z);
            let _e666 = global.member[_e80].member_4;
            let _e677 = ((((_e666.xyz * _e71.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e646), _e646), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e652), _e652), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e658), _e658), 0f, 1f), f32()).xyz * (1f - _e71.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e681 = vec4<f32>(_e677.x, _e677.y, _e677.z, 1f);
            let _e687 = vec4<f32>(_e681.x, _e681.y, _e681.z, min(0.03137255f, 0.02745098f));
            let _e691 = global_3.member[_e72].member_4;
            phi_11528_ = _e687;
            if (_e691 > 0u) {
                let _e712 = (f32(((_e691 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e687, vec4<f32>((f32(((_e691 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e691 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e691 >> u32(8u)) & 255u)) * 0.003921569f), _e712), vec4(_e712));
            }
            let _e717 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e717;
            phi_11531_ = true;
            break;
        }
    }
    let _e719 = phi_11529_;
    let _e721 = phi_11530_;
    let _e723 = phi_11531_;
    if !(_e723) {
        discard;
    }
    global_9 = _e721;
    global_10 = _e719;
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
