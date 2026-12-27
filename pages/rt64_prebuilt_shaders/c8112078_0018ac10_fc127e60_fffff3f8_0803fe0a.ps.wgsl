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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e68 = global_5;
    let _e69 = global_6;
    let _e70 = global_7;
    let _e71 = global_8;
    switch i32(0u) {
        default: {
            let _e74 = dpdx(_e69);
            let _e75 = dpdy(_e69);
            let _e79 = global_3.member[_e71].member;
            if (_e68.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e84 = global_3.member[_e71].member_2;
            let _e88 = global_1.member[_e84].member_5;
            let _e92 = global_1.member[_e84].member_6;
            let _e96 = global_1.member[_e84].member_7;
            let _e100 = global_1.member[_e84].member_8;
            let _e104 = global_1.member[_e84].member_9;
            let _e108 = global_1.member[_e84].member_10;
            let _e112 = global_1.member[_e84].member_11;
            let _e116 = global_1.member[_e84].member_12;
            let _e117 = global_3.member[_e71].member_2;
            let _e121 = global_2.member[_e117].member;
            let _e125 = global_2.member[_e117].member_1;
            let _e129 = global_2.member[_e117].member_2;
            let _e133 = global_2.member[_e117].member_3;
            let _e137 = global_2.member[_e117].member_4;
            let _e141 = global_2.member[_e117].member_6;
            let _e146 = ((_e69 * 1f) * vec2<f32>(_e96, _e100));
            phi_3800_ = _e146;
            if !(((_e141 & 2u) != 0u)) {
                phi_3800_ = (round((_e146 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e152 = phi_3800_;
            phi_3806_ = _e152;
            if ((_e141 & 32u) != 0u) {
                phi_3806_ = (_e152 + vec2<f32>(0.5f, 0.5f));
            }
            let _e157 = phi_3806_;
            let _e163 = ((_e141 & 16u) != 0u);
            if _e163 {
                let _e164 = (_e74 * _e125);
                let _e165 = (_e75 * _e125);
                let _e170 = fma(0.5f, log2(max(dot(_e164, _e164), dot(_e165, _e165))), -0.25f);
                let _e172 = (_e137.z - 1f);
                let _e173 = floor(_e170);
                phi_3911_ = u32(min(_e173, _e172));
                phi_3912_ = u32(min((_e173 + 1f), _e172));
                phi_3913_ = _e170;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e180 = phi_3911_;
            let _e182 = phi_3912_;
            let _e184 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e187 = phi_3923_;
                let _e189 = phi_3925_;
                let _e191 = phi_3927_;
                local = _e189;
                local_1 = _e187;
                local_4 = _e189;
                if (_e191 < select(1u, 2u, _e163)) {
                    let _e193 = (_e191 == 0u);
                    let _e194 = select(_e182, _e180, _e193);
                    let _e199 = vec2(f32((1u << u32((_e194 & 31u)))));
                    let _e200 = (fma(_e157, _e125, ((vec2<f32>(_e104, _e108) * _e121) * vec2<f32>(-0.25f, -0.25f))) / _e199);
                    let _e201 = (_e125 / _e199);
                    let _e203 = vec2<i32>(floor(_e200));
                    let _e215 = (fma(round((_e201.x * _e112)), 0.25f, (round((_e201.x * _e104)) * -0.25f)) + round((_e201.x - 1f)));
                    let _e217 = i32(clamp(f32(_e203.x), 0f, _e215));
                    let _e229 = (fma(round((_e201.y * _e116)), 0.25f, (round((_e201.y * _e108)) * -0.25f)) + round((_e201.y - 1f)));
                    let _e232 = vec2<i32>(_e217, i32(clamp(f32(_e203.y), 0f, _e229)));
                    let _e236 = i32(round((f32(_e88) * _e201.x)));
                    let _e237 = (_e236 > 0i);
                    phi_4028_ = false;
                    if _e237 {
                        let _e238 = (_e236 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e238 != 0i) {
                                    phi_4026_ = (_e217 - (_e238 * i32(floor((f32(_e217) / f32(_e238))))));
                                    break;
                                } else {
                                    phi_4026_ = _e217;
                                    break;
                                }
                            }
                        }
                        let _e249 = phi_4026_;
                        phi_4028_ = (_e249 >= _e236);
                    }
                    let _e252 = phi_4028_;
                    if _e252 {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4063_ = (_e217 - (_e236 * i32(floor((f32(_e217) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4063_ = _e217;
                                    break;
                                }
                            }
                        }
                        let _e278 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e236 - 1i) - _e278), _e232.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4046_ = (_e217 - (_e236 * i32(floor((f32(_e217) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4046_ = _e217;
                                    break;
                                }
                            }
                        }
                        let _e263 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e263, _e232.y);
                    }
                    let _e284 = phi_4066_;
                    let _e288 = i32(round((f32(_e92) * _e201.y)));
                    let _e289 = (_e288 > 0i);
                    phi_4097_ = false;
                    if _e289 {
                        let _e291 = (_e288 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e291 != 0i) {
                                    phi_4095_ = (_e284.y - (_e291 * i32(floor((f32(_e284.y) / f32(_e291))))));
                                    break;
                                } else {
                                    phi_4095_ = _e284.y;
                                    break;
                                }
                            }
                        }
                        let _e302 = phi_4095_;
                        phi_4097_ = (_e302 >= _e288);
                    }
                    let _e305 = phi_4097_;
                    if _e305 {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4132_ = (_e284.y - (_e288 * i32(floor((f32(_e284.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4132_ = _e284.y;
                                    break;
                                }
                            }
                        }
                        let _e333 = phi_4132_;
                        phi_4135_ = vec2<i32>(_e284.x, ((_e288 - 1i) - _e333));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4115_ = (_e284.y - (_e288 * i32(floor((f32(_e284.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4115_ = _e284.y;
                                    break;
                                }
                            }
                        }
                        let _e317 = phi_4115_;
                        phi_4135_ = vec2<i32>(_e284.x, _e317);
                    }
                    let _e339 = phi_4135_;
                    let _e343 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e339) & _e133) + _e129));
                    let _e344 = (_e203 + vec2<i32>(0i, 1i));
                    let _e348 = i32(clamp(f32(_e344.x), 0f, _e215));
                    let _e353 = vec2<i32>(_e348, i32(clamp(f32(_e344.y), 0f, _e229)));
                    phi_4256_ = false;
                    if _e237 {
                        let _e354 = (_e236 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e354 != 0i) {
                                    phi_4254_ = (_e348 - (_e354 * i32(floor((f32(_e348) / f32(_e354))))));
                                    break;
                                } else {
                                    phi_4254_ = _e348;
                                    break;
                                }
                            }
                        }
                        let _e365 = phi_4254_;
                        phi_4256_ = (_e365 >= _e236);
                    }
                    let _e368 = phi_4256_;
                    if _e368 {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4291_ = (_e348 - (_e236 * i32(floor((f32(_e348) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4291_ = _e348;
                                    break;
                                }
                            }
                        }
                        let _e394 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e236 - 1i) - _e394), _e353.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4274_ = (_e348 - (_e236 * i32(floor((f32(_e348) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4274_ = _e348;
                                    break;
                                }
                            }
                        }
                        let _e379 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e379, _e353.y);
                    }
                    let _e400 = phi_4294_;
                    phi_4325_ = false;
                    if _e289 {
                        let _e402 = (_e288 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e402 != 0i) {
                                    phi_4323_ = (_e400.y - (_e402 * i32(floor((f32(_e400.y) / f32(_e402))))));
                                    break;
                                } else {
                                    phi_4323_ = _e400.y;
                                    break;
                                }
                            }
                        }
                        let _e413 = phi_4323_;
                        phi_4325_ = (_e413 >= _e288);
                    }
                    let _e416 = phi_4325_;
                    if _e416 {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4360_ = (_e400.y - (_e288 * i32(floor((f32(_e400.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4360_ = _e400.y;
                                    break;
                                }
                            }
                        }
                        let _e444 = phi_4360_;
                        phi_4363_ = vec2<i32>(_e400.x, ((_e288 - 1i) - _e444));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4343_ = (_e400.y - (_e288 * i32(floor((f32(_e400.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4343_ = _e400.y;
                                    break;
                                }
                            }
                        }
                        let _e428 = phi_4343_;
                        phi_4363_ = vec2<i32>(_e400.x, _e428);
                    }
                    let _e450 = phi_4363_;
                    let _e454 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e450) & _e133) + _e129));
                    let _e455 = (_e203 + vec2<i32>(1i, 0i));
                    let _e459 = i32(clamp(f32(_e455.x), 0f, _e215));
                    let _e464 = vec2<i32>(_e459, i32(clamp(f32(_e455.y), 0f, _e229)));
                    phi_4484_ = false;
                    if _e237 {
                        let _e465 = (_e236 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e465 != 0i) {
                                    phi_4482_ = (_e459 - (_e465 * i32(floor((f32(_e459) / f32(_e465))))));
                                    break;
                                } else {
                                    phi_4482_ = _e459;
                                    break;
                                }
                            }
                        }
                        let _e476 = phi_4482_;
                        phi_4484_ = (_e476 >= _e236);
                    }
                    let _e479 = phi_4484_;
                    if _e479 {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4519_ = (_e459 - (_e236 * i32(floor((f32(_e459) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4519_ = _e459;
                                    break;
                                }
                            }
                        }
                        let _e505 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e236 - 1i) - _e505), _e464.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4502_ = (_e459 - (_e236 * i32(floor((f32(_e459) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4502_ = _e459;
                                    break;
                                }
                            }
                        }
                        let _e490 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e490, _e464.y);
                    }
                    let _e511 = phi_4522_;
                    phi_4553_ = false;
                    if _e289 {
                        let _e513 = (_e288 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e513 != 0i) {
                                    phi_4551_ = (_e511.y - (_e513 * i32(floor((f32(_e511.y) / f32(_e513))))));
                                    break;
                                } else {
                                    phi_4551_ = _e511.y;
                                    break;
                                }
                            }
                        }
                        let _e524 = phi_4551_;
                        phi_4553_ = (_e524 >= _e288);
                    }
                    let _e527 = phi_4553_;
                    if _e527 {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4588_ = (_e511.y - (_e288 * i32(floor((f32(_e511.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4588_ = _e511.y;
                                    break;
                                }
                            }
                        }
                        let _e555 = phi_4588_;
                        phi_4591_ = vec2<i32>(_e511.x, ((_e288 - 1i) - _e555));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4571_ = (_e511.y - (_e288 * i32(floor((f32(_e511.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4571_ = _e511.y;
                                    break;
                                }
                            }
                        }
                        let _e539 = phi_4571_;
                        phi_4591_ = vec2<i32>(_e511.x, _e539);
                    }
                    let _e561 = phi_4591_;
                    let _e565 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e561) & _e133) + _e129));
                    let _e566 = (_e203 + vec2<i32>(1i, 1i));
                    let _e570 = i32(clamp(f32(_e566.x), 0f, _e215));
                    let _e575 = vec2<i32>(_e570, i32(clamp(f32(_e566.y), 0f, _e229)));
                    phi_4712_ = false;
                    if _e237 {
                        let _e576 = (_e236 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e576 != 0i) {
                                    phi_4710_ = (_e570 - (_e576 * i32(floor((f32(_e570) / f32(_e576))))));
                                    break;
                                } else {
                                    phi_4710_ = _e570;
                                    break;
                                }
                            }
                        }
                        let _e587 = phi_4710_;
                        phi_4712_ = (_e587 >= _e236);
                    }
                    let _e590 = phi_4712_;
                    if _e590 {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4747_ = (_e570 - (_e236 * i32(floor((f32(_e570) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4747_ = _e570;
                                    break;
                                }
                            }
                        }
                        let _e616 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e236 - 1i) - _e616), _e575.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4730_ = (_e570 - (_e236 * i32(floor((f32(_e570) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4730_ = _e570;
                                    break;
                                }
                            }
                        }
                        let _e601 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e601, _e575.y);
                    }
                    let _e622 = phi_4750_;
                    phi_4781_ = false;
                    if _e289 {
                        let _e624 = (_e288 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e624 != 0i) {
                                    phi_4779_ = (_e622.y - (_e624 * i32(floor((f32(_e622.y) / f32(_e624))))));
                                    break;
                                } else {
                                    phi_4779_ = _e622.y;
                                    break;
                                }
                            }
                        }
                        let _e635 = phi_4779_;
                        phi_4781_ = (_e635 >= _e288);
                    }
                    let _e638 = phi_4781_;
                    if _e638 {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4816_ = (_e622.y - (_e288 * i32(floor((f32(_e622.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4816_ = _e622.y;
                                    break;
                                }
                            }
                        }
                        let _e666 = phi_4816_;
                        phi_4819_ = vec2<i32>(_e622.x, ((_e288 - 1i) - _e666));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e288 != 0i) {
                                    phi_4799_ = (_e622.y - (_e288 * i32(floor((f32(_e622.y) / f32(_e288))))));
                                    break;
                                } else {
                                    phi_4799_ = _e622.y;
                                    break;
                                }
                            }
                        }
                        let _e650 = phi_4799_;
                        phi_4819_ = vec2<i32>(_e622.x, _e650);
                    }
                    let _e672 = phi_4819_;
                    let _e676 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e672) & _e133) + _e129));
                    let _e677 = bitcast<i32>(_e194);
                    let _e682 = textureLoad(global_4, vec3<i32>(_e343.x, _e343.y, _e677).xy, _e677);
                    let _e687 = textureLoad(global_4, vec3<i32>(_e454.x, _e454.y, _e677).xy, _e677);
                    let _e692 = textureLoad(global_4, vec3<i32>(_e565.x, _e565.y, _e677).xy, _e677);
                    let _e697 = textureLoad(global_4, vec3<i32>(_e676.x, _e676.y, _e677).xy, _e677);
                    let _e699 = (_e200 - vec2<f32>(_e203));
                    let _e717 = mix((mix(_e682, _e692, vec4(_e699.x)) + ((_e687 - _e682) * _e699.y)), (mix(_e697, _e687, vec4((1f - _e699.x))) + ((_e692 - _e697) * (1f - _e699.y))), vec4(step(1f, (_e699.x + _e699.y))));
                    let _e718 = vec4(_e193);
                    local_2 = select(_e717, _e187, _e718);
                    local_3 = select(_e189, _e717, _e718);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e869 = local_2;
                    phi_3923_ = _e869;
                    let _e872 = local_3;
                    phi_3925_ = _e872;
                    phi_3927_ = (_e191 + 1u);
                }
            }
            if !(_e163) {
                let _e918 = local_4;
                phi_6579_ = _e918;
            } else {
                let _e726 = local;
                let _e728 = local_1;
                phi_6579_ = mix(_e726, _e728, vec4(fract(_e184)));
            }
            let _e731 = phi_6579_;
            phi_6594_ = _e731;
            if ((_e141 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e731.x, _e731.y, _e731.z, select(0f, 1f, ((i32((round((_e731.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e748 = phi_6594_;
            let _e752 = global.member[_e79].member;
            let _e755 = fma(_e748.xyz, _e70.xyz, vec3<f32>(0f, 0f, 0f));
            let _e757 = fma(0f, 0f, _e748.w);
            let _e759 = fma(2.0078433f, step(_e757, -0.50392157f), _e757);
            let _e764 = fma(2.0078433f, step(_e755.x, -1.0039216f), _e755.x);
            let _e769 = fma(2.0078433f, step(_e755.y, -1.0039216f), _e755.y);
            let _e774 = fma(2.0078433f, step(_e755.z, -1.0039216f), _e755.z);
            let _e780 = fma(_e752.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e764), _e764), fma(-2.0078433f, step(1.0039216f, _e769), _e769), fma(-2.0078433f, step(1.0039216f, _e774), _e774), fma(-2.0078433f, step(1.5039216f, _e759), _e759)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e783 = fma(2.0078433f, step(_e780.x, -0.50392157f), _e780.x);
            let _e789 = fma(2.0078433f, step(_e780.y, -0.50392157f), _e780.y);
            let _e795 = fma(2.0078433f, step(_e780.z, -0.50392157f), _e780.z);
            let _e803 = global.member[_e79].member_4;
            let _e814 = ((((_e803.xyz * _e70.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e783), _e783), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e789), _e789), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e795), _e795), 0f, 1f), f32()).xyz * (1f - _e70.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e818 = vec4<f32>(_e814.x, _e814.y, _e814.z, 1f);
            let _e824 = vec4<f32>(_e818.x, _e818.y, _e818.z, min(0.03137255f, 0.02745098f));
            let _e828 = global_3.member[_e71].member_4;
            phi_11528_ = _e824;
            if (_e828 > 0u) {
                let _e849 = (f32(((_e828 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e824, vec4<f32>((f32(((_e828 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e828 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e828 >> u32(8u)) & 255u)) * 0.003921569f), _e849), vec4(_e849));
            }
            let _e854 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e854;
            phi_11531_ = true;
            break;
        }
    }
    let _e856 = phi_11529_;
    let _e858 = phi_11530_;
    let _e860 = phi_11531_;
    if !(_e860) {
        discard;
    }
    global_9 = _e858;
    global_10 = _e856;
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
