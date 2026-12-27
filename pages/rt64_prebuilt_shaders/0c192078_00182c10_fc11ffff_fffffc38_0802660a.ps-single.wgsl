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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;
    var local_7: vec4<f32>;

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
            let _e103 = global_3.member[_e61].member_2;
            let _e107 = global_2.member[_e103].member;
            let _e111 = global_2.member[_e103].member_1;
            let _e115 = global_2.member[_e103].member_2;
            let _e119 = global_2.member[_e103].member_3;
            let _e123 = global_2.member[_e103].member_4;
            let _e127 = global_2.member[_e103].member_6;
            let _e132 = ((_e60 * 1f) * vec2<f32>(_e86, _e90));
            phi_3800_ = _e132;
            if !(((_e127 & 2u) != 0u)) {
                phi_3800_ = (round((_e132 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e138 = phi_3800_;
            phi_3806_ = _e138;
            if ((_e127 & 32u) != 0u) {
                phi_3806_ = (_e138 + vec2<f32>(0.5f, 0.5f));
            }
            let _e143 = phi_3806_;
            let _e149 = ((_e127 & 16u) != 0u);
            if _e149 {
                let _e150 = (_e64 * _e111);
                let _e151 = (_e65 * _e111);
                let _e156 = fma(0.5f, log2(max(dot(_e150, _e150), dot(_e151, _e151))), -0.25f);
                let _e158 = (_e123.z - 1f);
                let _e159 = floor(_e156);
                phi_3911_ = u32(min(_e159, _e158));
                phi_3912_ = u32(min((_e159 + 1f), _e158));
                phi_3913_ = _e156;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e166 = phi_3911_;
            let _e168 = phi_3912_;
            let _e170 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e173 = phi_3923_;
                let _e175 = phi_3925_;
                let _e177 = phi_3927_;
                local_3 = _e175;
                local_4 = _e173;
                local_7 = _e175;
                if (_e177 < select(1u, 2u, _e149)) {
                    let _e179 = (_e177 == 0u);
                    let _e180 = select(_e168, _e166, _e179);
                    let _e185 = vec2(f32((1u << u32((_e180 & 31u)))));
                    let _e186 = (fma(_e143, _e111, ((vec2<f32>(_e94, _e98) * _e107) * vec2<f32>(-0.25f, -0.25f))) / _e185);
                    let _e187 = (_e111 / _e185);
                    let _e189 = vec2<i32>(floor(_e186));
                    let _e201 = (fma(round((_e187.x * _e102)), 0.25f, (round((_e187.x * _e94)) * -0.25f)) + round((_e187.x - 1f)));
                    let _e203 = i32(clamp(f32(_e189.x), 0f, _e201));
                    let _e207 = i32(round((f32(_e78) * _e187.x)));
                    let _e208 = (_e207 > 0i);
                    phi_4028_ = false;
                    if _e208 {
                        let _e209 = (_e207 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e209 != 0i) {
                                    phi_4026_ = (_e203 - (_e209 * i32(floor((f32(_e203) / f32(_e209))))));
                                    break;
                                } else {
                                    phi_4026_ = _e203;
                                    break;
                                }
                            }
                        }
                        let _e220 = phi_4026_;
                        phi_4028_ = (_e220 >= _e207);
                    }
                    let _e223 = phi_4028_;
                    if _e223 {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4063_ = (_e203 - (_e207 * i32(floor((f32(_e203) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4063_ = _e203;
                                    break;
                                }
                            }
                        }
                        let _e249 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e207 - 1i) - _e249), _e189.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4046_ = (_e203 - (_e207 * i32(floor((f32(_e203) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4046_ = _e203;
                                    break;
                                }
                            }
                        }
                        let _e234 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e234, _e189.y);
                    }
                    let _e255 = phi_4066_;
                    let _e260 = i32(round((f32(_e82) * _e187.y)));
                    switch i32(0u) {
                        default: {
                            let _e263 = (_e260 != 0i);
                            local = _e263;
                            local_1 = _e263;
                            local_2 = _e263;
                            if _e263 {
                                phi_4115_ = (_e255.y - (_e260 * i32(floor((f32(_e255.y) / f32(_e260))))));
                                break;
                            } else {
                                phi_4115_ = _e255.y;
                                break;
                            }
                        }
                    }
                    let _e272 = phi_4115_;
                    let _e279 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e255.x, _e272)) & _e119) + _e115));
                    let _e280 = (_e189 + vec2<i32>(0i, 1i));
                    let _e284 = i32(clamp(f32(_e280.x), 0f, _e201));
                    phi_4256_ = false;
                    if _e208 {
                        let _e285 = (_e207 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e285 != 0i) {
                                    phi_4254_ = (_e284 - (_e285 * i32(floor((f32(_e284) / f32(_e285))))));
                                    break;
                                } else {
                                    phi_4254_ = _e284;
                                    break;
                                }
                            }
                        }
                        let _e296 = phi_4254_;
                        phi_4256_ = (_e296 >= _e207);
                    }
                    let _e299 = phi_4256_;
                    if _e299 {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4291_ = (_e284 - (_e207 * i32(floor((f32(_e284) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4291_ = _e284;
                                    break;
                                }
                            }
                        }
                        let _e325 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e207 - 1i) - _e325), _e280.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4274_ = (_e284 - (_e207 * i32(floor((f32(_e284) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4274_ = _e284;
                                    break;
                                }
                            }
                        }
                        let _e310 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e310, _e280.y);
                    }
                    let _e331 = phi_4294_;
                    switch i32(0u) {
                        default: {
                            let _e335 = local;
                            if _e335 {
                                phi_4343_ = (_e331.y - (_e260 * i32(floor((f32(_e331.y) / f32(_e260))))));
                                break;
                            } else {
                                phi_4343_ = _e331.y;
                                break;
                            }
                        }
                    }
                    let _e344 = phi_4343_;
                    let _e351 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e331.x, _e344)) & _e119) + _e115));
                    let _e352 = (_e189 + vec2<i32>(1i, 0i));
                    let _e356 = i32(clamp(f32(_e352.x), 0f, _e201));
                    phi_4484_ = false;
                    if _e208 {
                        let _e357 = (_e207 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e357 != 0i) {
                                    phi_4482_ = (_e356 - (_e357 * i32(floor((f32(_e356) / f32(_e357))))));
                                    break;
                                } else {
                                    phi_4482_ = _e356;
                                    break;
                                }
                            }
                        }
                        let _e368 = phi_4482_;
                        phi_4484_ = (_e368 >= _e207);
                    }
                    let _e371 = phi_4484_;
                    if _e371 {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4519_ = (_e356 - (_e207 * i32(floor((f32(_e356) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4519_ = _e356;
                                    break;
                                }
                            }
                        }
                        let _e397 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e207 - 1i) - _e397), _e352.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4502_ = (_e356 - (_e207 * i32(floor((f32(_e356) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4502_ = _e356;
                                    break;
                                }
                            }
                        }
                        let _e382 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e382, _e352.y);
                    }
                    let _e403 = phi_4522_;
                    switch i32(0u) {
                        default: {
                            let _e407 = local_1;
                            if _e407 {
                                phi_4571_ = (_e403.y - (_e260 * i32(floor((f32(_e403.y) / f32(_e260))))));
                                break;
                            } else {
                                phi_4571_ = _e403.y;
                                break;
                            }
                        }
                    }
                    let _e416 = phi_4571_;
                    let _e423 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e403.x, _e416)) & _e119) + _e115));
                    let _e424 = (_e189 + vec2<i32>(1i, 1i));
                    let _e428 = i32(clamp(f32(_e424.x), 0f, _e201));
                    phi_4712_ = false;
                    if _e208 {
                        let _e429 = (_e207 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e429 != 0i) {
                                    phi_4710_ = (_e428 - (_e429 * i32(floor((f32(_e428) / f32(_e429))))));
                                    break;
                                } else {
                                    phi_4710_ = _e428;
                                    break;
                                }
                            }
                        }
                        let _e440 = phi_4710_;
                        phi_4712_ = (_e440 >= _e207);
                    }
                    let _e443 = phi_4712_;
                    if _e443 {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4747_ = (_e428 - (_e207 * i32(floor((f32(_e428) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4747_ = _e428;
                                    break;
                                }
                            }
                        }
                        let _e469 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e207 - 1i) - _e469), _e424.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e207 != 0i) {
                                    phi_4730_ = (_e428 - (_e207 * i32(floor((f32(_e428) / f32(_e207))))));
                                    break;
                                } else {
                                    phi_4730_ = _e428;
                                    break;
                                }
                            }
                        }
                        let _e454 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e454, _e424.y);
                    }
                    let _e475 = phi_4750_;
                    switch i32(0u) {
                        default: {
                            let _e479 = local_2;
                            if _e479 {
                                phi_4799_ = (_e475.y - (_e260 * i32(floor((f32(_e475.y) / f32(_e260))))));
                                break;
                            } else {
                                phi_4799_ = _e475.y;
                                break;
                            }
                        }
                    }
                    let _e488 = phi_4799_;
                    let _e495 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e475.x, _e488)) & _e119) + _e115));
                    let _e496 = bitcast<i32>(_e180);
                    let _e501 = textureLoad(global_4, vec3<i32>(_e279.x, _e279.y, _e496).xy, _e496);
                    let _e506 = textureLoad(global_4, vec3<i32>(_e351.x, _e351.y, _e496).xy, _e496);
                    let _e511 = textureLoad(global_4, vec3<i32>(_e423.x, _e423.y, _e496).xy, _e496);
                    let _e516 = textureLoad(global_4, vec3<i32>(_e495.x, _e495.y, _e496).xy, _e496);
                    let _e518 = (_e186 - vec2<f32>(_e189));
                    let _e536 = mix((mix(_e501, _e511, vec4(_e518.x)) + ((_e506 - _e501) * _e518.y)), (mix(_e516, _e506, vec4((1f - _e518.x))) + ((_e511 - _e516) * (1f - _e518.y))), vec4(step(1f, (_e518.x + _e518.y))));
                    let _e537 = vec4(_e179);
                    local_5 = select(_e536, _e173, _e537);
                    local_6 = select(_e175, _e536, _e537);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e643 = local_5;
                    phi_3923_ = _e643;
                    let _e646 = local_6;
                    phi_3925_ = _e646;
                    phi_3927_ = (_e177 + 1u);
                }
            }
            if !(_e149) {
                let _e679 = local_7;
                phi_6579_ = _e679;
            } else {
                let _e545 = local_3;
                let _e547 = local_4;
                phi_6579_ = mix(_e545, _e547, vec4(fract(_e170)));
            }
            let _e550 = phi_6579_;
            let _e554 = global.member[_e69].member;
            let _e557 = fma(_e550.xyz, _e554.xyz, vec3<f32>(0f, 0f, 0f));
            let _e560 = fma(2.0078433f, step(_e557.x, -0.50392157f), _e557.x);
            let _e565 = fma(2.0078433f, step(_e557.y, -0.50392157f), _e557.y);
            let _e570 = fma(2.0078433f, step(_e557.z, -0.50392157f), _e557.z);
            let _e575 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e560), _e560), fma(-2.0078433f, step(1.5039216f, _e565), _e565), fma(-2.0078433f, step(1.5039216f, _e570), _e570), f32()).xyz);
            let _e578 = fma(2.0078433f, step(_e575.x, -0.50392157f), _e575.x);
            let _e584 = fma(2.0078433f, step(_e575.y, -0.50392157f), _e575.y);
            let _e590 = fma(2.0078433f, step(_e575.z, -0.50392157f), _e575.z);
            let _e594 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e578), _e578), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e584), _e584), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e590), _e590), 0f, 1f), 1f);
            let _e600 = vec4<f32>(_e594.x, _e594.y, _e594.z, min(0.03137255f, 0.02745098f));
            let _e604 = global_3.member[_e61].member_4;
            phi_11533_ = _e600;
            if (_e604 > 0u) {
                let _e625 = (f32(((_e604 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e600, vec4<f32>((f32(((_e604 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e604 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e604 >> u32(8u)) & 255u)) * 0.003921569f), _e625), vec4(_e625));
            }
            let _e630 = phi_11533_;
            phi_11534_ = _e630;
            phi_11535_ = true;
            break;
        }
    }
    let _e632 = phi_11534_;
    let _e634 = phi_11535_;
    if !(_e634) {
        discard;
    }
    global_9 = _e632;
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
