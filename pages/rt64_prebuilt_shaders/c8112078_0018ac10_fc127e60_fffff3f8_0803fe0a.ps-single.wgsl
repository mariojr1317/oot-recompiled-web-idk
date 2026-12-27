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
    var phi_4095_: i32;
    var phi_4097_: bool;
    var phi_4115_: i32;
    var phi_4132_: i32;
    var phi_4135_: vec2<i32>;
    var phi_4254_: i32;
    var phi_4256_: bool;
    var phi_4274_: i32;
    var phi_4291_: i32;
    var phi_4294_: vec2<i32>;
    var phi_4323_: i32;
    var phi_4325_: bool;
    var phi_4343_: i32;
    var phi_4360_: i32;
    var phi_4363_: vec2<i32>;
    var phi_4482_: i32;
    var phi_4484_: bool;
    var phi_4502_: i32;
    var phi_4519_: i32;
    var phi_4522_: vec2<i32>;
    var phi_4551_: i32;
    var phi_4553_: bool;
    var phi_4571_: i32;
    var phi_4588_: i32;
    var phi_4591_: vec2<i32>;
    var phi_4710_: i32;
    var phi_4712_: bool;
    var phi_4730_: i32;
    var phi_4747_: i32;
    var phi_4750_: vec2<i32>;
    var phi_4779_: i32;
    var phi_4781_: bool;
    var phi_4799_: i32;
    var phi_4816_: i32;
    var phi_4819_: vec2<i32>;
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

    let _e66 = global_5;
    let _e67 = global_6;
    let _e68 = global_7;
    let _e69 = global_8;
    switch i32(0u) {
        default: {
            let _e72 = dpdx(_e67);
            let _e73 = dpdy(_e67);
            let _e77 = global_3.member[_e69].member;
            if (_e66.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e82 = global_3.member[_e69].member_2;
            let _e86 = global_1.member[_e82].member_5;
            let _e90 = global_1.member[_e82].member_6;
            let _e94 = global_1.member[_e82].member_7;
            let _e98 = global_1.member[_e82].member_8;
            let _e102 = global_1.member[_e82].member_9;
            let _e106 = global_1.member[_e82].member_10;
            let _e110 = global_1.member[_e82].member_11;
            let _e114 = global_1.member[_e82].member_12;
            let _e115 = global_3.member[_e69].member_2;
            let _e119 = global_2.member[_e115].member;
            let _e123 = global_2.member[_e115].member_1;
            let _e127 = global_2.member[_e115].member_2;
            let _e131 = global_2.member[_e115].member_3;
            let _e135 = global_2.member[_e115].member_4;
            let _e139 = global_2.member[_e115].member_6;
            let _e144 = ((_e67 * 1f) * vec2<f32>(_e94, _e98));
            phi_3800_ = _e144;
            if !(((_e139 & 2u) != 0u)) {
                phi_3800_ = (round((_e144 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e150 = phi_3800_;
            phi_3806_ = _e150;
            if ((_e139 & 32u) != 0u) {
                phi_3806_ = (_e150 + vec2<f32>(0.5f, 0.5f));
            }
            let _e155 = phi_3806_;
            let _e161 = ((_e139 & 16u) != 0u);
            if _e161 {
                let _e162 = (_e72 * _e123);
                let _e163 = (_e73 * _e123);
                let _e168 = fma(0.5f, log2(max(dot(_e162, _e162), dot(_e163, _e163))), -0.25f);
                let _e170 = (_e135.z - 1f);
                let _e171 = floor(_e168);
                phi_3911_ = u32(min(_e171, _e170));
                phi_3912_ = u32(min((_e171 + 1f), _e170));
                phi_3913_ = _e168;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e178 = phi_3911_;
            let _e180 = phi_3912_;
            let _e182 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e185 = phi_3923_;
                let _e187 = phi_3925_;
                let _e189 = phi_3927_;
                local = _e187;
                local_1 = _e185;
                local_4 = _e187;
                if (_e189 < select(1u, 2u, _e161)) {
                    let _e191 = (_e189 == 0u);
                    let _e192 = select(_e180, _e178, _e191);
                    let _e197 = vec2(f32((1u << u32((_e192 & 31u)))));
                    let _e198 = (fma(_e155, _e123, ((vec2<f32>(_e102, _e106) * _e119) * vec2<f32>(-0.25f, -0.25f))) / _e197);
                    let _e199 = (_e123 / _e197);
                    let _e201 = vec2<i32>(floor(_e198));
                    let _e213 = (fma(round((_e199.x * _e110)), 0.25f, (round((_e199.x * _e102)) * -0.25f)) + round((_e199.x - 1f)));
                    let _e215 = i32(clamp(f32(_e201.x), 0f, _e213));
                    let _e227 = (fma(round((_e199.y * _e114)), 0.25f, (round((_e199.y * _e106)) * -0.25f)) + round((_e199.y - 1f)));
                    let _e230 = vec2<i32>(_e215, i32(clamp(f32(_e201.y), 0f, _e227)));
                    let _e234 = i32(round((f32(_e86) * _e199.x)));
                    let _e235 = (_e234 > 0i);
                    phi_4028_ = false;
                    if _e235 {
                        let _e236 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4026_ = (_e215 - (_e236 * i32(floor((f32(_e215) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4026_ = _e215;
                                    break;
                                }
                            }
                        }
                        let _e247 = phi_4026_;
                        phi_4028_ = (_e247 >= _e234);
                    }
                    let _e250 = phi_4028_;
                    if _e250 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4063_ = (_e215 - (_e234 * i32(floor((f32(_e215) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4063_ = _e215;
                                    break;
                                }
                            }
                        }
                        let _e276 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e234 - 1i) - _e276), _e230.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4046_ = (_e215 - (_e234 * i32(floor((f32(_e215) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4046_ = _e215;
                                    break;
                                }
                            }
                        }
                        let _e261 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e261, _e230.y);
                    }
                    let _e282 = phi_4066_;
                    let _e286 = i32(round((f32(_e90) * _e199.y)));
                    let _e287 = (_e286 > 0i);
                    phi_4097_ = false;
                    if _e287 {
                        let _e289 = (_e286 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e289 != 0i) {
                                    phi_4095_ = (_e282.y - (_e289 * i32(floor((f32(_e282.y) / f32(_e289))))));
                                    break;
                                } else {
                                    phi_4095_ = _e282.y;
                                    break;
                                }
                            }
                        }
                        let _e300 = phi_4095_;
                        phi_4097_ = (_e300 >= _e286);
                    }
                    let _e303 = phi_4097_;
                    if _e303 {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4132_ = (_e282.y - (_e286 * i32(floor((f32(_e282.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4132_ = _e282.y;
                                    break;
                                }
                            }
                        }
                        let _e331 = phi_4132_;
                        phi_4135_ = vec2<i32>(_e282.x, ((_e286 - 1i) - _e331));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4115_ = (_e282.y - (_e286 * i32(floor((f32(_e282.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4115_ = _e282.y;
                                    break;
                                }
                            }
                        }
                        let _e315 = phi_4115_;
                        phi_4135_ = vec2<i32>(_e282.x, _e315);
                    }
                    let _e337 = phi_4135_;
                    let _e341 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e337) & _e131) + _e127));
                    let _e342 = (_e201 + vec2<i32>(0i, 1i));
                    let _e346 = i32(clamp(f32(_e342.x), 0f, _e213));
                    let _e351 = vec2<i32>(_e346, i32(clamp(f32(_e342.y), 0f, _e227)));
                    phi_4256_ = false;
                    if _e235 {
                        let _e352 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e352 != 0i) {
                                    phi_4254_ = (_e346 - (_e352 * i32(floor((f32(_e346) / f32(_e352))))));
                                    break;
                                } else {
                                    phi_4254_ = _e346;
                                    break;
                                }
                            }
                        }
                        let _e363 = phi_4254_;
                        phi_4256_ = (_e363 >= _e234);
                    }
                    let _e366 = phi_4256_;
                    if _e366 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4291_ = (_e346 - (_e234 * i32(floor((f32(_e346) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4291_ = _e346;
                                    break;
                                }
                            }
                        }
                        let _e392 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e234 - 1i) - _e392), _e351.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4274_ = (_e346 - (_e234 * i32(floor((f32(_e346) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4274_ = _e346;
                                    break;
                                }
                            }
                        }
                        let _e377 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e377, _e351.y);
                    }
                    let _e398 = phi_4294_;
                    phi_4325_ = false;
                    if _e287 {
                        let _e400 = (_e286 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e400 != 0i) {
                                    phi_4323_ = (_e398.y - (_e400 * i32(floor((f32(_e398.y) / f32(_e400))))));
                                    break;
                                } else {
                                    phi_4323_ = _e398.y;
                                    break;
                                }
                            }
                        }
                        let _e411 = phi_4323_;
                        phi_4325_ = (_e411 >= _e286);
                    }
                    let _e414 = phi_4325_;
                    if _e414 {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4360_ = (_e398.y - (_e286 * i32(floor((f32(_e398.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4360_ = _e398.y;
                                    break;
                                }
                            }
                        }
                        let _e442 = phi_4360_;
                        phi_4363_ = vec2<i32>(_e398.x, ((_e286 - 1i) - _e442));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4343_ = (_e398.y - (_e286 * i32(floor((f32(_e398.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4343_ = _e398.y;
                                    break;
                                }
                            }
                        }
                        let _e426 = phi_4343_;
                        phi_4363_ = vec2<i32>(_e398.x, _e426);
                    }
                    let _e448 = phi_4363_;
                    let _e452 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e448) & _e131) + _e127));
                    let _e453 = (_e201 + vec2<i32>(1i, 0i));
                    let _e457 = i32(clamp(f32(_e453.x), 0f, _e213));
                    let _e462 = vec2<i32>(_e457, i32(clamp(f32(_e453.y), 0f, _e227)));
                    phi_4484_ = false;
                    if _e235 {
                        let _e463 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e463 != 0i) {
                                    phi_4482_ = (_e457 - (_e463 * i32(floor((f32(_e457) / f32(_e463))))));
                                    break;
                                } else {
                                    phi_4482_ = _e457;
                                    break;
                                }
                            }
                        }
                        let _e474 = phi_4482_;
                        phi_4484_ = (_e474 >= _e234);
                    }
                    let _e477 = phi_4484_;
                    if _e477 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4519_ = (_e457 - (_e234 * i32(floor((f32(_e457) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4519_ = _e457;
                                    break;
                                }
                            }
                        }
                        let _e503 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e234 - 1i) - _e503), _e462.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4502_ = (_e457 - (_e234 * i32(floor((f32(_e457) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4502_ = _e457;
                                    break;
                                }
                            }
                        }
                        let _e488 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e488, _e462.y);
                    }
                    let _e509 = phi_4522_;
                    phi_4553_ = false;
                    if _e287 {
                        let _e511 = (_e286 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e511 != 0i) {
                                    phi_4551_ = (_e509.y - (_e511 * i32(floor((f32(_e509.y) / f32(_e511))))));
                                    break;
                                } else {
                                    phi_4551_ = _e509.y;
                                    break;
                                }
                            }
                        }
                        let _e522 = phi_4551_;
                        phi_4553_ = (_e522 >= _e286);
                    }
                    let _e525 = phi_4553_;
                    if _e525 {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4588_ = (_e509.y - (_e286 * i32(floor((f32(_e509.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4588_ = _e509.y;
                                    break;
                                }
                            }
                        }
                        let _e553 = phi_4588_;
                        phi_4591_ = vec2<i32>(_e509.x, ((_e286 - 1i) - _e553));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4571_ = (_e509.y - (_e286 * i32(floor((f32(_e509.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4571_ = _e509.y;
                                    break;
                                }
                            }
                        }
                        let _e537 = phi_4571_;
                        phi_4591_ = vec2<i32>(_e509.x, _e537);
                    }
                    let _e559 = phi_4591_;
                    let _e563 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e559) & _e131) + _e127));
                    let _e564 = (_e201 + vec2<i32>(1i, 1i));
                    let _e568 = i32(clamp(f32(_e564.x), 0f, _e213));
                    let _e573 = vec2<i32>(_e568, i32(clamp(f32(_e564.y), 0f, _e227)));
                    phi_4712_ = false;
                    if _e235 {
                        let _e574 = (_e234 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e574 != 0i) {
                                    phi_4710_ = (_e568 - (_e574 * i32(floor((f32(_e568) / f32(_e574))))));
                                    break;
                                } else {
                                    phi_4710_ = _e568;
                                    break;
                                }
                            }
                        }
                        let _e585 = phi_4710_;
                        phi_4712_ = (_e585 >= _e234);
                    }
                    let _e588 = phi_4712_;
                    if _e588 {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4747_ = (_e568 - (_e234 * i32(floor((f32(_e568) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4747_ = _e568;
                                    break;
                                }
                            }
                        }
                        let _e614 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e234 - 1i) - _e614), _e573.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e234 != 0i) {
                                    phi_4730_ = (_e568 - (_e234 * i32(floor((f32(_e568) / f32(_e234))))));
                                    break;
                                } else {
                                    phi_4730_ = _e568;
                                    break;
                                }
                            }
                        }
                        let _e599 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e599, _e573.y);
                    }
                    let _e620 = phi_4750_;
                    phi_4781_ = false;
                    if _e287 {
                        let _e622 = (_e286 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e622 != 0i) {
                                    phi_4779_ = (_e620.y - (_e622 * i32(floor((f32(_e620.y) / f32(_e622))))));
                                    break;
                                } else {
                                    phi_4779_ = _e620.y;
                                    break;
                                }
                            }
                        }
                        let _e633 = phi_4779_;
                        phi_4781_ = (_e633 >= _e286);
                    }
                    let _e636 = phi_4781_;
                    if _e636 {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4816_ = (_e620.y - (_e286 * i32(floor((f32(_e620.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4816_ = _e620.y;
                                    break;
                                }
                            }
                        }
                        let _e664 = phi_4816_;
                        phi_4819_ = vec2<i32>(_e620.x, ((_e286 - 1i) - _e664));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e286 != 0i) {
                                    phi_4799_ = (_e620.y - (_e286 * i32(floor((f32(_e620.y) / f32(_e286))))));
                                    break;
                                } else {
                                    phi_4799_ = _e620.y;
                                    break;
                                }
                            }
                        }
                        let _e648 = phi_4799_;
                        phi_4819_ = vec2<i32>(_e620.x, _e648);
                    }
                    let _e670 = phi_4819_;
                    let _e674 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e670) & _e131) + _e127));
                    let _e675 = bitcast<i32>(_e192);
                    let _e680 = textureLoad(global_4, vec3<i32>(_e341.x, _e341.y, _e675).xy, _e675);
                    let _e685 = textureLoad(global_4, vec3<i32>(_e452.x, _e452.y, _e675).xy, _e675);
                    let _e690 = textureLoad(global_4, vec3<i32>(_e563.x, _e563.y, _e675).xy, _e675);
                    let _e695 = textureLoad(global_4, vec3<i32>(_e674.x, _e674.y, _e675).xy, _e675);
                    let _e697 = (_e198 - vec2<f32>(_e201));
                    let _e715 = mix((mix(_e680, _e690, vec4(_e697.x)) + ((_e685 - _e680) * _e697.y)), (mix(_e695, _e685, vec4((1f - _e697.x))) + ((_e690 - _e695) * (1f - _e697.y))), vec4(step(1f, (_e697.x + _e697.y))));
                    let _e716 = vec4(_e191);
                    local_2 = select(_e715, _e185, _e716);
                    local_3 = select(_e187, _e715, _e716);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e865 = local_2;
                    phi_3923_ = _e865;
                    let _e868 = local_3;
                    phi_3925_ = _e868;
                    phi_3927_ = (_e189 + 1u);
                }
            }
            if !(_e161) {
                let _e914 = local_4;
                phi_6579_ = _e914;
            } else {
                let _e724 = local;
                let _e726 = local_1;
                phi_6579_ = mix(_e724, _e726, vec4(fract(_e182)));
            }
            let _e729 = phi_6579_;
            phi_6594_ = _e729;
            if ((_e139 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e729.x, _e729.y, _e729.z, select(0f, 1f, ((i32((round((_e729.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e746 = phi_6594_;
            let _e750 = global.member[_e77].member;
            let _e753 = fma(_e746.xyz, _e68.xyz, vec3<f32>(0f, 0f, 0f));
            let _e755 = fma(0f, 0f, _e746.w);
            let _e757 = fma(2.0078433f, step(_e755, -0.50392157f), _e755);
            let _e762 = fma(2.0078433f, step(_e753.x, -1.0039216f), _e753.x);
            let _e767 = fma(2.0078433f, step(_e753.y, -1.0039216f), _e753.y);
            let _e772 = fma(2.0078433f, step(_e753.z, -1.0039216f), _e753.z);
            let _e778 = fma(_e750.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e762), _e762), fma(-2.0078433f, step(1.0039216f, _e767), _e767), fma(-2.0078433f, step(1.0039216f, _e772), _e772), fma(-2.0078433f, step(1.5039216f, _e757), _e757)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e781 = fma(2.0078433f, step(_e778.x, -0.50392157f), _e778.x);
            let _e787 = fma(2.0078433f, step(_e778.y, -0.50392157f), _e778.y);
            let _e793 = fma(2.0078433f, step(_e778.z, -0.50392157f), _e778.z);
            let _e801 = global.member[_e77].member_4;
            let _e812 = ((((_e801.xyz * _e68.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e781), _e781), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e787), _e787), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e793), _e793), 0f, 1f), f32()).xyz * (1f - _e68.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e816 = vec4<f32>(_e812.x, _e812.y, _e812.z, 1f);
            let _e822 = vec4<f32>(_e816.x, _e816.y, _e816.z, min(0.03137255f, 0.02745098f));
            let _e826 = global_3.member[_e69].member_4;
            phi_11533_ = _e822;
            if (_e826 > 0u) {
                let _e847 = (f32(((_e826 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e822, vec4<f32>((f32(((_e826 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e826 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e826 >> u32(8u)) & 255u)) * 0.003921569f), _e847), vec4(_e847));
            }
            let _e852 = phi_11533_;
            phi_11534_ = _e852;
            phi_11535_ = true;
            break;
        }
    }
    let _e854 = phi_11534_;
    let _e856 = phi_11535_;
    if !(_e856) {
        discard;
    }
    global_9 = _e854;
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
