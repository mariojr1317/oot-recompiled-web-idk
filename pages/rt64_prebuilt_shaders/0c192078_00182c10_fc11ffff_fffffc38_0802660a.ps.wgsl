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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;

    let _e61 = global_5;
    let _e62 = global_6;
    let _e63 = global_8;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e62);
            let _e67 = dpdy(_e62);
            let _e71 = global_3.member[_e63].member;
            if (_e61.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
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
            let _e134 = ((_e62 * 1f) * vec2<f32>(_e88, _e92));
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
                local_3 = _e177;
                local_4 = _e175;
                local_7 = _e177;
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
                    let _e210 = (_e209 > 0i);
                    phi_4028_ = false;
                    if _e210 {
                        let _e211 = (_e209 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e211 != 0i) {
                                    phi_4026_ = (_e205 - (_e211 * i32(floor((f32(_e205) / f32(_e211))))));
                                    break;
                                } else {
                                    phi_4026_ = _e205;
                                    break;
                                }
                            }
                        }
                        let _e222 = phi_4026_;
                        phi_4028_ = (_e222 >= _e209);
                    }
                    let _e225 = phi_4028_;
                    if _e225 {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4063_ = (_e205 - (_e209 * i32(floor((f32(_e205) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4063_ = _e205;
                                    break;
                                }
                            }
                        }
                        let _e251 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e209 - 1i) - _e251), _e191.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4046_ = (_e205 - (_e209 * i32(floor((f32(_e205) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4046_ = _e205;
                                    break;
                                }
                            }
                        }
                        let _e236 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e236, _e191.y);
                    }
                    let _e257 = phi_4066_;
                    let _e262 = i32(round((f32(_e84) * _e189.y)));
                    switch i32(0u) {
                        default: {
                            let _e265 = (_e262 != 0i);
                            local = _e265;
                            local_1 = _e265;
                            local_2 = _e265;
                            if _e265 {
                                phi_4115_ = (_e257.y - (_e262 * i32(floor((f32(_e257.y) / f32(_e262))))));
                                break;
                            } else {
                                phi_4115_ = _e257.y;
                                break;
                            }
                        }
                    }
                    let _e274 = phi_4115_;
                    let _e281 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e257.x, _e274)) & _e121) + _e117));
                    let _e282 = (_e191 + vec2<i32>(0i, 1i));
                    let _e286 = i32(clamp(f32(_e282.x), 0f, _e203));
                    phi_4256_ = false;
                    if _e210 {
                        let _e287 = (_e209 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e287 != 0i) {
                                    phi_4254_ = (_e286 - (_e287 * i32(floor((f32(_e286) / f32(_e287))))));
                                    break;
                                } else {
                                    phi_4254_ = _e286;
                                    break;
                                }
                            }
                        }
                        let _e298 = phi_4254_;
                        phi_4256_ = (_e298 >= _e209);
                    }
                    let _e301 = phi_4256_;
                    if _e301 {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4291_ = (_e286 - (_e209 * i32(floor((f32(_e286) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4291_ = _e286;
                                    break;
                                }
                            }
                        }
                        let _e327 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e209 - 1i) - _e327), _e282.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4274_ = (_e286 - (_e209 * i32(floor((f32(_e286) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4274_ = _e286;
                                    break;
                                }
                            }
                        }
                        let _e312 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e312, _e282.y);
                    }
                    let _e333 = phi_4294_;
                    switch i32(0u) {
                        default: {
                            let _e337 = local;
                            if _e337 {
                                phi_4343_ = (_e333.y - (_e262 * i32(floor((f32(_e333.y) / f32(_e262))))));
                                break;
                            } else {
                                phi_4343_ = _e333.y;
                                break;
                            }
                        }
                    }
                    let _e346 = phi_4343_;
                    let _e353 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e333.x, _e346)) & _e121) + _e117));
                    let _e354 = (_e191 + vec2<i32>(1i, 0i));
                    let _e358 = i32(clamp(f32(_e354.x), 0f, _e203));
                    phi_4484_ = false;
                    if _e210 {
                        let _e359 = (_e209 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e359 != 0i) {
                                    phi_4482_ = (_e358 - (_e359 * i32(floor((f32(_e358) / f32(_e359))))));
                                    break;
                                } else {
                                    phi_4482_ = _e358;
                                    break;
                                }
                            }
                        }
                        let _e370 = phi_4482_;
                        phi_4484_ = (_e370 >= _e209);
                    }
                    let _e373 = phi_4484_;
                    if _e373 {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4519_ = (_e358 - (_e209 * i32(floor((f32(_e358) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4519_ = _e358;
                                    break;
                                }
                            }
                        }
                        let _e399 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e209 - 1i) - _e399), _e354.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4502_ = (_e358 - (_e209 * i32(floor((f32(_e358) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4502_ = _e358;
                                    break;
                                }
                            }
                        }
                        let _e384 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e384, _e354.y);
                    }
                    let _e405 = phi_4522_;
                    switch i32(0u) {
                        default: {
                            let _e409 = local_1;
                            if _e409 {
                                phi_4571_ = (_e405.y - (_e262 * i32(floor((f32(_e405.y) / f32(_e262))))));
                                break;
                            } else {
                                phi_4571_ = _e405.y;
                                break;
                            }
                        }
                    }
                    let _e418 = phi_4571_;
                    let _e425 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e405.x, _e418)) & _e121) + _e117));
                    let _e426 = (_e191 + vec2<i32>(1i, 1i));
                    let _e430 = i32(clamp(f32(_e426.x), 0f, _e203));
                    phi_4712_ = false;
                    if _e210 {
                        let _e431 = (_e209 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e431 != 0i) {
                                    phi_4710_ = (_e430 - (_e431 * i32(floor((f32(_e430) / f32(_e431))))));
                                    break;
                                } else {
                                    phi_4710_ = _e430;
                                    break;
                                }
                            }
                        }
                        let _e442 = phi_4710_;
                        phi_4712_ = (_e442 >= _e209);
                    }
                    let _e445 = phi_4712_;
                    if _e445 {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4747_ = (_e430 - (_e209 * i32(floor((f32(_e430) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4747_ = _e430;
                                    break;
                                }
                            }
                        }
                        let _e471 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e209 - 1i) - _e471), _e426.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4730_ = (_e430 - (_e209 * i32(floor((f32(_e430) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4730_ = _e430;
                                    break;
                                }
                            }
                        }
                        let _e456 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e456, _e426.y);
                    }
                    let _e477 = phi_4750_;
                    switch i32(0u) {
                        default: {
                            let _e481 = local_2;
                            if _e481 {
                                phi_4799_ = (_e477.y - (_e262 * i32(floor((f32(_e477.y) / f32(_e262))))));
                                break;
                            } else {
                                phi_4799_ = _e477.y;
                                break;
                            }
                        }
                    }
                    let _e490 = phi_4799_;
                    let _e497 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e477.x, _e490)) & _e121) + _e117));
                    let _e498 = bitcast<i32>(_e182);
                    let _e503 = textureLoad(global_4, vec3<i32>(_e281.x, _e281.y, _e498).xy, _e498);
                    let _e508 = textureLoad(global_4, vec3<i32>(_e353.x, _e353.y, _e498).xy, _e498);
                    let _e513 = textureLoad(global_4, vec3<i32>(_e425.x, _e425.y, _e498).xy, _e498);
                    let _e518 = textureLoad(global_4, vec3<i32>(_e497.x, _e497.y, _e498).xy, _e498);
                    let _e520 = (_e188 - vec2<f32>(_e191));
                    let _e538 = mix((mix(_e503, _e513, vec4(_e520.x)) + ((_e508 - _e503) * _e520.y)), (mix(_e518, _e508, vec4((1f - _e520.x))) + ((_e513 - _e518) * (1f - _e520.y))), vec4(step(1f, (_e520.x + _e520.y))));
                    let _e539 = vec4(_e181);
                    local_5 = select(_e538, _e175, _e539);
                    local_6 = select(_e177, _e538, _e539);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e647 = local_5;
                    phi_3923_ = _e647;
                    let _e650 = local_6;
                    phi_3925_ = _e650;
                    phi_3927_ = (_e179 + 1u);
                }
            }
            if !(_e151) {
                let _e683 = local_7;
                phi_6579_ = _e683;
            } else {
                let _e547 = local_3;
                let _e549 = local_4;
                phi_6579_ = mix(_e547, _e549, vec4(fract(_e172)));
            }
            let _e552 = phi_6579_;
            let _e556 = global.member[_e71].member;
            let _e559 = fma(_e552.xyz, _e556.xyz, vec3<f32>(0f, 0f, 0f));
            let _e562 = fma(2.0078433f, step(_e559.x, -0.50392157f), _e559.x);
            let _e567 = fma(2.0078433f, step(_e559.y, -0.50392157f), _e559.y);
            let _e572 = fma(2.0078433f, step(_e559.z, -0.50392157f), _e559.z);
            let _e577 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e562), _e562), fma(-2.0078433f, step(1.5039216f, _e567), _e567), fma(-2.0078433f, step(1.5039216f, _e572), _e572), f32()).xyz);
            let _e580 = fma(2.0078433f, step(_e577.x, -0.50392157f), _e577.x);
            let _e586 = fma(2.0078433f, step(_e577.y, -0.50392157f), _e577.y);
            let _e592 = fma(2.0078433f, step(_e577.z, -0.50392157f), _e577.z);
            let _e596 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e580), _e580), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e586), _e586), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e592), _e592), 0f, 1f), 1f);
            let _e602 = vec4<f32>(_e596.x, _e596.y, _e596.z, min(0.03137255f, 0.02745098f));
            let _e606 = global_3.member[_e63].member_4;
            phi_11528_ = _e602;
            if (_e606 > 0u) {
                let _e627 = (f32(((_e606 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e602, vec4<f32>((f32(((_e606 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e606 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e606 >> u32(8u)) & 255u)) * 0.003921569f), _e627), vec4(_e627));
            }
            let _e632 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e632;
            phi_11531_ = true;
            break;
        }
    }
    let _e634 = phi_11529_;
    let _e636 = phi_11530_;
    let _e638 = phi_11531_;
    if !(_e638) {
        discard;
    }
    global_9 = _e636;
    global_10 = _e634;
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
