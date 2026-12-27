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
    var phi_692_: vec2<f32>;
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

    let _e60 = global_5;
    let _e61 = global_6;
    let _e62 = global_8;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e75 = global_3.member[_e62].member_9;
            let _e79 = global_3.member[_e62].member_10;
            let _e83 = global_3.member[_e62].member_11;
            let _e87 = global_3.member[_e62].member_12;
            phi_692_ = _e61;
            if (_e83 >= _e75) {
                phi_692_ = clamp(_e61, vec2<f32>(_e75, _e79), vec2<f32>(_e83, _e87));
            }
            let _e93 = phi_692_;
            let _e97 = global_3.member[_e62].member_2;
            let _e101 = global_1.member[_e97].member_5;
            let _e105 = global_1.member[_e97].member_6;
            let _e109 = global_1.member[_e97].member_7;
            let _e113 = global_1.member[_e97].member_8;
            let _e117 = global_1.member[_e97].member_9;
            let _e121 = global_1.member[_e97].member_10;
            let _e125 = global_1.member[_e97].member_11;
            let _e129 = global_1.member[_e97].member_12;
            let _e130 = global_3.member[_e62].member_2;
            let _e134 = global_2.member[_e130].member;
            let _e138 = global_2.member[_e130].member_1;
            let _e142 = global_2.member[_e130].member_2;
            let _e146 = global_2.member[_e130].member_3;
            let _e150 = global_2.member[_e130].member_4;
            let _e154 = global_2.member[_e130].member_6;
            let _e159 = ((_e93 * 1f) * vec2<f32>(_e109, _e113));
            phi_3800_ = _e159;
            if !(((_e154 & 2u) != 0u)) {
                phi_3800_ = (round((_e159 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e165 = phi_3800_;
            phi_3806_ = _e165;
            if ((_e154 & 32u) != 0u) {
                phi_3806_ = (_e165 + vec2<f32>(0.5f, 0.5f));
            }
            let _e170 = phi_3806_;
            let _e176 = ((_e154 & 16u) != 0u);
            if _e176 {
                let _e177 = (_e65 * _e138);
                let _e178 = (_e66 * _e138);
                let _e183 = fma(0.5f, log2(max(dot(_e177, _e177), dot(_e178, _e178))), -0.25f);
                let _e185 = (_e150.z - 1f);
                let _e186 = floor(_e183);
                phi_3911_ = u32(min(_e186, _e185));
                phi_3912_ = u32(min((_e186 + 1f), _e185));
                phi_3913_ = _e183;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e193 = phi_3911_;
            let _e195 = phi_3912_;
            let _e197 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e200 = phi_3923_;
                let _e202 = phi_3925_;
                let _e204 = phi_3927_;
                local = _e202;
                local_1 = _e200;
                local_4 = _e202;
                if (_e204 < select(1u, 2u, _e176)) {
                    let _e206 = (_e204 == 0u);
                    let _e207 = select(_e195, _e193, _e206);
                    let _e212 = vec2(f32((1u << u32((_e207 & 31u)))));
                    let _e213 = (fma(_e170, _e138, ((vec2<f32>(_e117, _e121) * _e134) * vec2<f32>(-0.25f, -0.25f))) / _e212);
                    let _e214 = (_e138 / _e212);
                    let _e216 = vec2<i32>(floor(_e213));
                    let _e228 = (fma(round((_e214.x * _e125)), 0.25f, (round((_e214.x * _e117)) * -0.25f)) + round((_e214.x - 1f)));
                    let _e230 = i32(clamp(f32(_e216.x), 0f, _e228));
                    let _e242 = (fma(round((_e214.y * _e129)), 0.25f, (round((_e214.y * _e121)) * -0.25f)) + round((_e214.y - 1f)));
                    let _e245 = vec2<i32>(_e230, i32(clamp(f32(_e216.y), 0f, _e242)));
                    let _e249 = i32(round((f32(_e101) * _e214.x)));
                    let _e250 = (_e249 > 0i);
                    phi_4028_ = false;
                    if _e250 {
                        let _e251 = (_e249 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4026_ = (_e230 - (_e251 * i32(floor((f32(_e230) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4026_ = _e230;
                                    break;
                                }
                            }
                        }
                        let _e262 = phi_4026_;
                        phi_4028_ = (_e262 >= _e249);
                    }
                    let _e265 = phi_4028_;
                    if _e265 {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4063_ = (_e230 - (_e249 * i32(floor((f32(_e230) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4063_ = _e230;
                                    break;
                                }
                            }
                        }
                        let _e291 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e249 - 1i) - _e291), _e245.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4046_ = (_e230 - (_e249 * i32(floor((f32(_e230) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4046_ = _e230;
                                    break;
                                }
                            }
                        }
                        let _e276 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e276, _e245.y);
                    }
                    let _e297 = phi_4066_;
                    let _e301 = i32(round((f32(_e105) * _e214.y)));
                    let _e302 = (_e301 > 0i);
                    phi_4097_ = false;
                    if _e302 {
                        let _e304 = (_e301 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e304 != 0i) {
                                    phi_4095_ = (_e297.y - (_e304 * i32(floor((f32(_e297.y) / f32(_e304))))));
                                    break;
                                } else {
                                    phi_4095_ = _e297.y;
                                    break;
                                }
                            }
                        }
                        let _e315 = phi_4095_;
                        phi_4097_ = (_e315 >= _e301);
                    }
                    let _e318 = phi_4097_;
                    if _e318 {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4132_ = (_e297.y - (_e301 * i32(floor((f32(_e297.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4132_ = _e297.y;
                                    break;
                                }
                            }
                        }
                        let _e346 = phi_4132_;
                        phi_4135_ = vec2<i32>(_e297.x, ((_e301 - 1i) - _e346));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4115_ = (_e297.y - (_e301 * i32(floor((f32(_e297.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4115_ = _e297.y;
                                    break;
                                }
                            }
                        }
                        let _e330 = phi_4115_;
                        phi_4135_ = vec2<i32>(_e297.x, _e330);
                    }
                    let _e352 = phi_4135_;
                    let _e356 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e352) & _e146) + _e142));
                    let _e357 = (_e216 + vec2<i32>(0i, 1i));
                    let _e361 = i32(clamp(f32(_e357.x), 0f, _e228));
                    let _e366 = vec2<i32>(_e361, i32(clamp(f32(_e357.y), 0f, _e242)));
                    phi_4256_ = false;
                    if _e250 {
                        let _e367 = (_e249 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e367 != 0i) {
                                    phi_4254_ = (_e361 - (_e367 * i32(floor((f32(_e361) / f32(_e367))))));
                                    break;
                                } else {
                                    phi_4254_ = _e361;
                                    break;
                                }
                            }
                        }
                        let _e378 = phi_4254_;
                        phi_4256_ = (_e378 >= _e249);
                    }
                    let _e381 = phi_4256_;
                    if _e381 {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4291_ = (_e361 - (_e249 * i32(floor((f32(_e361) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4291_ = _e361;
                                    break;
                                }
                            }
                        }
                        let _e407 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e249 - 1i) - _e407), _e366.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4274_ = (_e361 - (_e249 * i32(floor((f32(_e361) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4274_ = _e361;
                                    break;
                                }
                            }
                        }
                        let _e392 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e392, _e366.y);
                    }
                    let _e413 = phi_4294_;
                    phi_4325_ = false;
                    if _e302 {
                        let _e415 = (_e301 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e415 != 0i) {
                                    phi_4323_ = (_e413.y - (_e415 * i32(floor((f32(_e413.y) / f32(_e415))))));
                                    break;
                                } else {
                                    phi_4323_ = _e413.y;
                                    break;
                                }
                            }
                        }
                        let _e426 = phi_4323_;
                        phi_4325_ = (_e426 >= _e301);
                    }
                    let _e429 = phi_4325_;
                    if _e429 {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4360_ = (_e413.y - (_e301 * i32(floor((f32(_e413.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4360_ = _e413.y;
                                    break;
                                }
                            }
                        }
                        let _e457 = phi_4360_;
                        phi_4363_ = vec2<i32>(_e413.x, ((_e301 - 1i) - _e457));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4343_ = (_e413.y - (_e301 * i32(floor((f32(_e413.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4343_ = _e413.y;
                                    break;
                                }
                            }
                        }
                        let _e441 = phi_4343_;
                        phi_4363_ = vec2<i32>(_e413.x, _e441);
                    }
                    let _e463 = phi_4363_;
                    let _e467 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e463) & _e146) + _e142));
                    let _e468 = (_e216 + vec2<i32>(1i, 0i));
                    let _e472 = i32(clamp(f32(_e468.x), 0f, _e228));
                    let _e477 = vec2<i32>(_e472, i32(clamp(f32(_e468.y), 0f, _e242)));
                    phi_4484_ = false;
                    if _e250 {
                        let _e478 = (_e249 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e478 != 0i) {
                                    phi_4482_ = (_e472 - (_e478 * i32(floor((f32(_e472) / f32(_e478))))));
                                    break;
                                } else {
                                    phi_4482_ = _e472;
                                    break;
                                }
                            }
                        }
                        let _e489 = phi_4482_;
                        phi_4484_ = (_e489 >= _e249);
                    }
                    let _e492 = phi_4484_;
                    if _e492 {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4519_ = (_e472 - (_e249 * i32(floor((f32(_e472) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4519_ = _e472;
                                    break;
                                }
                            }
                        }
                        let _e518 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e249 - 1i) - _e518), _e477.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4502_ = (_e472 - (_e249 * i32(floor((f32(_e472) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4502_ = _e472;
                                    break;
                                }
                            }
                        }
                        let _e503 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e503, _e477.y);
                    }
                    let _e524 = phi_4522_;
                    phi_4553_ = false;
                    if _e302 {
                        let _e526 = (_e301 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e526 != 0i) {
                                    phi_4551_ = (_e524.y - (_e526 * i32(floor((f32(_e524.y) / f32(_e526))))));
                                    break;
                                } else {
                                    phi_4551_ = _e524.y;
                                    break;
                                }
                            }
                        }
                        let _e537 = phi_4551_;
                        phi_4553_ = (_e537 >= _e301);
                    }
                    let _e540 = phi_4553_;
                    if _e540 {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4588_ = (_e524.y - (_e301 * i32(floor((f32(_e524.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4588_ = _e524.y;
                                    break;
                                }
                            }
                        }
                        let _e568 = phi_4588_;
                        phi_4591_ = vec2<i32>(_e524.x, ((_e301 - 1i) - _e568));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4571_ = (_e524.y - (_e301 * i32(floor((f32(_e524.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4571_ = _e524.y;
                                    break;
                                }
                            }
                        }
                        let _e552 = phi_4571_;
                        phi_4591_ = vec2<i32>(_e524.x, _e552);
                    }
                    let _e574 = phi_4591_;
                    let _e578 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e574) & _e146) + _e142));
                    let _e579 = (_e216 + vec2<i32>(1i, 1i));
                    let _e583 = i32(clamp(f32(_e579.x), 0f, _e228));
                    let _e588 = vec2<i32>(_e583, i32(clamp(f32(_e579.y), 0f, _e242)));
                    phi_4712_ = false;
                    if _e250 {
                        let _e589 = (_e249 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e589 != 0i) {
                                    phi_4710_ = (_e583 - (_e589 * i32(floor((f32(_e583) / f32(_e589))))));
                                    break;
                                } else {
                                    phi_4710_ = _e583;
                                    break;
                                }
                            }
                        }
                        let _e600 = phi_4710_;
                        phi_4712_ = (_e600 >= _e249);
                    }
                    let _e603 = phi_4712_;
                    if _e603 {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4747_ = (_e583 - (_e249 * i32(floor((f32(_e583) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4747_ = _e583;
                                    break;
                                }
                            }
                        }
                        let _e629 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e249 - 1i) - _e629), _e588.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e249 != 0i) {
                                    phi_4730_ = (_e583 - (_e249 * i32(floor((f32(_e583) / f32(_e249))))));
                                    break;
                                } else {
                                    phi_4730_ = _e583;
                                    break;
                                }
                            }
                        }
                        let _e614 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e614, _e588.y);
                    }
                    let _e635 = phi_4750_;
                    phi_4781_ = false;
                    if _e302 {
                        let _e637 = (_e301 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e637 != 0i) {
                                    phi_4779_ = (_e635.y - (_e637 * i32(floor((f32(_e635.y) / f32(_e637))))));
                                    break;
                                } else {
                                    phi_4779_ = _e635.y;
                                    break;
                                }
                            }
                        }
                        let _e648 = phi_4779_;
                        phi_4781_ = (_e648 >= _e301);
                    }
                    let _e651 = phi_4781_;
                    if _e651 {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4816_ = (_e635.y - (_e301 * i32(floor((f32(_e635.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4816_ = _e635.y;
                                    break;
                                }
                            }
                        }
                        let _e679 = phi_4816_;
                        phi_4819_ = vec2<i32>(_e635.x, ((_e301 - 1i) - _e679));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e301 != 0i) {
                                    phi_4799_ = (_e635.y - (_e301 * i32(floor((f32(_e635.y) / f32(_e301))))));
                                    break;
                                } else {
                                    phi_4799_ = _e635.y;
                                    break;
                                }
                            }
                        }
                        let _e663 = phi_4799_;
                        phi_4819_ = vec2<i32>(_e635.x, _e663);
                    }
                    let _e685 = phi_4819_;
                    let _e689 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e685) & _e146) + _e142));
                    let _e690 = bitcast<i32>(_e207);
                    let _e695 = textureLoad(global_4, vec3<i32>(_e356.x, _e356.y, _e690).xy, _e690);
                    let _e700 = textureLoad(global_4, vec3<i32>(_e467.x, _e467.y, _e690).xy, _e690);
                    let _e705 = textureLoad(global_4, vec3<i32>(_e578.x, _e578.y, _e690).xy, _e690);
                    let _e710 = textureLoad(global_4, vec3<i32>(_e689.x, _e689.y, _e690).xy, _e690);
                    let _e712 = (_e213 - vec2<f32>(_e216));
                    let _e730 = mix((mix(_e695, _e705, vec4(_e712.x)) + ((_e700 - _e695) * _e712.y)), (mix(_e710, _e700, vec4((1f - _e712.x))) + ((_e705 - _e710) * (1f - _e712.y))), vec4(step(1f, (_e712.x + _e712.y))));
                    let _e731 = vec4(_e206);
                    local_2 = select(_e730, _e200, _e731);
                    local_3 = select(_e202, _e730, _e731);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e850 = local_2;
                    phi_3923_ = _e850;
                    let _e853 = local_3;
                    phi_3925_ = _e853;
                    phi_3927_ = (_e204 + 1u);
                }
            }
            if !(_e176) {
                let _e899 = local_4;
                phi_6579_ = _e899;
            } else {
                let _e739 = local;
                let _e741 = local_1;
                phi_6579_ = mix(_e739, _e741, vec4(fract(_e197)));
            }
            let _e744 = phi_6579_;
            phi_6594_ = _e744;
            if ((_e154 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e744.x, _e744.y, _e744.z, select(0f, 1f, ((i32((round((_e744.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e761 = phi_6594_;
            let _e765 = global.member[_e70].member;
            let _e768 = fma(_e761.xyz, _e765.xyz, vec3<f32>(0f, 0f, 0f));
            let _e771 = fma(_e761.w, _e765.w, 0f);
            let _e774 = fma(2.0078433f, step(_e768.x, -0.50392157f), _e768.x);
            let _e780 = fma(2.0078433f, step(_e768.y, -0.50392157f), _e768.y);
            let _e786 = fma(2.0078433f, step(_e768.z, -0.50392157f), _e768.z);
            let _e791 = fma(2.0078433f, step(_e771, -0.50392157f), _e771);
            let _e794 = clamp(fma(-2.0078433f, step(1.5039216f, _e791), _e791), 0f, 1f);
            let _e799 = global.member[_e70].member_5[3i];
            if (_e794 < _e799) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e801 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e774), _e774), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e780), _e780), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e786), _e786), 0f, 1f), _e794);
            let _e806 = vec4<f32>(_e801.x, _e801.y, _e801.z, _e794);
            let _e810 = global_3.member[_e62].member_4;
            phi_11533_ = _e806;
            if (_e810 > 0u) {
                let _e831 = (f32(((_e810 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e806, vec4<f32>((f32(((_e810 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e810 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e810 >> u32(8u)) & 255u)) * 0.003921569f), _e831), vec4(_e831));
            }
            let _e836 = phi_11533_;
            phi_11534_ = _e836;
            phi_11535_ = true;
            break;
        }
    }
    let _e838 = phi_11534_;
    let _e840 = phi_11535_;
    if !(_e840) {
        discard;
    }
    global_9 = _e838;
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
