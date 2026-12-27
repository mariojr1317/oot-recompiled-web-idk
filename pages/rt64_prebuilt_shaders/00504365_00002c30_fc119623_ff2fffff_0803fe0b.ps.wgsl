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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    let _e62 = global_5;
    let _e63 = global_6;
    let _e64 = global_8;
    switch i32(0u) {
        default: {
            let _e67 = dpdx(_e63);
            let _e68 = dpdy(_e63);
            let _e72 = global_3.member[_e64].member;
            if (_e62.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e77 = global_3.member[_e64].member_9;
            let _e81 = global_3.member[_e64].member_10;
            let _e85 = global_3.member[_e64].member_11;
            let _e89 = global_3.member[_e64].member_12;
            phi_692_ = _e63;
            if (_e85 >= _e77) {
                phi_692_ = clamp(_e63, vec2<f32>(_e77, _e81), vec2<f32>(_e85, _e89));
            }
            let _e95 = phi_692_;
            let _e99 = global_3.member[_e64].member_2;
            let _e103 = global_1.member[_e99].member_5;
            let _e107 = global_1.member[_e99].member_6;
            let _e111 = global_1.member[_e99].member_7;
            let _e115 = global_1.member[_e99].member_8;
            let _e119 = global_1.member[_e99].member_9;
            let _e123 = global_1.member[_e99].member_10;
            let _e127 = global_1.member[_e99].member_11;
            let _e131 = global_1.member[_e99].member_12;
            let _e132 = global_3.member[_e64].member_2;
            let _e136 = global_2.member[_e132].member;
            let _e140 = global_2.member[_e132].member_1;
            let _e144 = global_2.member[_e132].member_2;
            let _e148 = global_2.member[_e132].member_3;
            let _e152 = global_2.member[_e132].member_4;
            let _e156 = global_2.member[_e132].member_6;
            let _e161 = ((_e95 * 1f) * vec2<f32>(_e111, _e115));
            phi_3800_ = _e161;
            if !(((_e156 & 2u) != 0u)) {
                phi_3800_ = (round((_e161 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e167 = phi_3800_;
            phi_3806_ = _e167;
            if ((_e156 & 32u) != 0u) {
                phi_3806_ = (_e167 + vec2<f32>(0.5f, 0.5f));
            }
            let _e172 = phi_3806_;
            let _e178 = ((_e156 & 16u) != 0u);
            if _e178 {
                let _e179 = (_e67 * _e140);
                let _e180 = (_e68 * _e140);
                let _e185 = fma(0.5f, log2(max(dot(_e179, _e179), dot(_e180, _e180))), -0.25f);
                let _e187 = (_e152.z - 1f);
                let _e188 = floor(_e185);
                phi_3911_ = u32(min(_e188, _e187));
                phi_3912_ = u32(min((_e188 + 1f), _e187));
                phi_3913_ = _e185;
            } else {
                phi_3911_ = 0u;
                phi_3912_ = 0u;
                phi_3913_ = f32();
            }
            let _e195 = phi_3911_;
            let _e197 = phi_3912_;
            let _e199 = phi_3913_;
            phi_3923_ = vec4<f32>();
            phi_3925_ = vec4<f32>();
            phi_3927_ = 0u;
            loop {
                let _e202 = phi_3923_;
                let _e204 = phi_3925_;
                let _e206 = phi_3927_;
                local = _e204;
                local_1 = _e202;
                local_4 = _e204;
                if (_e206 < select(1u, 2u, _e178)) {
                    let _e208 = (_e206 == 0u);
                    let _e209 = select(_e197, _e195, _e208);
                    let _e214 = vec2(f32((1u << u32((_e209 & 31u)))));
                    let _e215 = (fma(_e172, _e140, ((vec2<f32>(_e119, _e123) * _e136) * vec2<f32>(-0.25f, -0.25f))) / _e214);
                    let _e216 = (_e140 / _e214);
                    let _e218 = vec2<i32>(floor(_e215));
                    let _e230 = (fma(round((_e216.x * _e127)), 0.25f, (round((_e216.x * _e119)) * -0.25f)) + round((_e216.x - 1f)));
                    let _e232 = i32(clamp(f32(_e218.x), 0f, _e230));
                    let _e244 = (fma(round((_e216.y * _e131)), 0.25f, (round((_e216.y * _e123)) * -0.25f)) + round((_e216.y - 1f)));
                    let _e247 = vec2<i32>(_e232, i32(clamp(f32(_e218.y), 0f, _e244)));
                    let _e251 = i32(round((f32(_e103) * _e216.x)));
                    let _e252 = (_e251 > 0i);
                    phi_4028_ = false;
                    if _e252 {
                        let _e253 = (_e251 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e253 != 0i) {
                                    phi_4026_ = (_e232 - (_e253 * i32(floor((f32(_e232) / f32(_e253))))));
                                    break;
                                } else {
                                    phi_4026_ = _e232;
                                    break;
                                }
                            }
                        }
                        let _e264 = phi_4026_;
                        phi_4028_ = (_e264 >= _e251);
                    }
                    let _e267 = phi_4028_;
                    if _e267 {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4063_ = (_e232 - (_e251 * i32(floor((f32(_e232) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4063_ = _e232;
                                    break;
                                }
                            }
                        }
                        let _e293 = phi_4063_;
                        phi_4066_ = vec2<i32>(((_e251 - 1i) - _e293), _e247.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4046_ = (_e232 - (_e251 * i32(floor((f32(_e232) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4046_ = _e232;
                                    break;
                                }
                            }
                        }
                        let _e278 = phi_4046_;
                        phi_4066_ = vec2<i32>(_e278, _e247.y);
                    }
                    let _e299 = phi_4066_;
                    let _e303 = i32(round((f32(_e107) * _e216.y)));
                    let _e304 = (_e303 > 0i);
                    phi_4097_ = false;
                    if _e304 {
                        let _e306 = (_e303 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e306 != 0i) {
                                    phi_4095_ = (_e299.y - (_e306 * i32(floor((f32(_e299.y) / f32(_e306))))));
                                    break;
                                } else {
                                    phi_4095_ = _e299.y;
                                    break;
                                }
                            }
                        }
                        let _e317 = phi_4095_;
                        phi_4097_ = (_e317 >= _e303);
                    }
                    let _e320 = phi_4097_;
                    if _e320 {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4132_ = (_e299.y - (_e303 * i32(floor((f32(_e299.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4132_ = _e299.y;
                                    break;
                                }
                            }
                        }
                        let _e348 = phi_4132_;
                        phi_4135_ = vec2<i32>(_e299.x, ((_e303 - 1i) - _e348));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4115_ = (_e299.y - (_e303 * i32(floor((f32(_e299.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4115_ = _e299.y;
                                    break;
                                }
                            }
                        }
                        let _e332 = phi_4115_;
                        phi_4135_ = vec2<i32>(_e299.x, _e332);
                    }
                    let _e354 = phi_4135_;
                    let _e358 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e354) & _e148) + _e144));
                    let _e359 = (_e218 + vec2<i32>(0i, 1i));
                    let _e363 = i32(clamp(f32(_e359.x), 0f, _e230));
                    let _e368 = vec2<i32>(_e363, i32(clamp(f32(_e359.y), 0f, _e244)));
                    phi_4256_ = false;
                    if _e252 {
                        let _e369 = (_e251 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e369 != 0i) {
                                    phi_4254_ = (_e363 - (_e369 * i32(floor((f32(_e363) / f32(_e369))))));
                                    break;
                                } else {
                                    phi_4254_ = _e363;
                                    break;
                                }
                            }
                        }
                        let _e380 = phi_4254_;
                        phi_4256_ = (_e380 >= _e251);
                    }
                    let _e383 = phi_4256_;
                    if _e383 {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4291_ = (_e363 - (_e251 * i32(floor((f32(_e363) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4291_ = _e363;
                                    break;
                                }
                            }
                        }
                        let _e409 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e251 - 1i) - _e409), _e368.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4274_ = (_e363 - (_e251 * i32(floor((f32(_e363) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4274_ = _e363;
                                    break;
                                }
                            }
                        }
                        let _e394 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e394, _e368.y);
                    }
                    let _e415 = phi_4294_;
                    phi_4325_ = false;
                    if _e304 {
                        let _e417 = (_e303 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e417 != 0i) {
                                    phi_4323_ = (_e415.y - (_e417 * i32(floor((f32(_e415.y) / f32(_e417))))));
                                    break;
                                } else {
                                    phi_4323_ = _e415.y;
                                    break;
                                }
                            }
                        }
                        let _e428 = phi_4323_;
                        phi_4325_ = (_e428 >= _e303);
                    }
                    let _e431 = phi_4325_;
                    if _e431 {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4360_ = (_e415.y - (_e303 * i32(floor((f32(_e415.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4360_ = _e415.y;
                                    break;
                                }
                            }
                        }
                        let _e459 = phi_4360_;
                        phi_4363_ = vec2<i32>(_e415.x, ((_e303 - 1i) - _e459));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4343_ = (_e415.y - (_e303 * i32(floor((f32(_e415.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4343_ = _e415.y;
                                    break;
                                }
                            }
                        }
                        let _e443 = phi_4343_;
                        phi_4363_ = vec2<i32>(_e415.x, _e443);
                    }
                    let _e465 = phi_4363_;
                    let _e469 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e465) & _e148) + _e144));
                    let _e470 = (_e218 + vec2<i32>(1i, 0i));
                    let _e474 = i32(clamp(f32(_e470.x), 0f, _e230));
                    let _e479 = vec2<i32>(_e474, i32(clamp(f32(_e470.y), 0f, _e244)));
                    phi_4484_ = false;
                    if _e252 {
                        let _e480 = (_e251 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e480 != 0i) {
                                    phi_4482_ = (_e474 - (_e480 * i32(floor((f32(_e474) / f32(_e480))))));
                                    break;
                                } else {
                                    phi_4482_ = _e474;
                                    break;
                                }
                            }
                        }
                        let _e491 = phi_4482_;
                        phi_4484_ = (_e491 >= _e251);
                    }
                    let _e494 = phi_4484_;
                    if _e494 {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4519_ = (_e474 - (_e251 * i32(floor((f32(_e474) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4519_ = _e474;
                                    break;
                                }
                            }
                        }
                        let _e520 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e251 - 1i) - _e520), _e479.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4502_ = (_e474 - (_e251 * i32(floor((f32(_e474) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4502_ = _e474;
                                    break;
                                }
                            }
                        }
                        let _e505 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e505, _e479.y);
                    }
                    let _e526 = phi_4522_;
                    phi_4553_ = false;
                    if _e304 {
                        let _e528 = (_e303 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e528 != 0i) {
                                    phi_4551_ = (_e526.y - (_e528 * i32(floor((f32(_e526.y) / f32(_e528))))));
                                    break;
                                } else {
                                    phi_4551_ = _e526.y;
                                    break;
                                }
                            }
                        }
                        let _e539 = phi_4551_;
                        phi_4553_ = (_e539 >= _e303);
                    }
                    let _e542 = phi_4553_;
                    if _e542 {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4588_ = (_e526.y - (_e303 * i32(floor((f32(_e526.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4588_ = _e526.y;
                                    break;
                                }
                            }
                        }
                        let _e570 = phi_4588_;
                        phi_4591_ = vec2<i32>(_e526.x, ((_e303 - 1i) - _e570));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4571_ = (_e526.y - (_e303 * i32(floor((f32(_e526.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4571_ = _e526.y;
                                    break;
                                }
                            }
                        }
                        let _e554 = phi_4571_;
                        phi_4591_ = vec2<i32>(_e526.x, _e554);
                    }
                    let _e576 = phi_4591_;
                    let _e580 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e576) & _e148) + _e144));
                    let _e581 = (_e218 + vec2<i32>(1i, 1i));
                    let _e585 = i32(clamp(f32(_e581.x), 0f, _e230));
                    let _e590 = vec2<i32>(_e585, i32(clamp(f32(_e581.y), 0f, _e244)));
                    phi_4712_ = false;
                    if _e252 {
                        let _e591 = (_e251 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e591 != 0i) {
                                    phi_4710_ = (_e585 - (_e591 * i32(floor((f32(_e585) / f32(_e591))))));
                                    break;
                                } else {
                                    phi_4710_ = _e585;
                                    break;
                                }
                            }
                        }
                        let _e602 = phi_4710_;
                        phi_4712_ = (_e602 >= _e251);
                    }
                    let _e605 = phi_4712_;
                    if _e605 {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4747_ = (_e585 - (_e251 * i32(floor((f32(_e585) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4747_ = _e585;
                                    break;
                                }
                            }
                        }
                        let _e631 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e251 - 1i) - _e631), _e590.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e251 != 0i) {
                                    phi_4730_ = (_e585 - (_e251 * i32(floor((f32(_e585) / f32(_e251))))));
                                    break;
                                } else {
                                    phi_4730_ = _e585;
                                    break;
                                }
                            }
                        }
                        let _e616 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e616, _e590.y);
                    }
                    let _e637 = phi_4750_;
                    phi_4781_ = false;
                    if _e304 {
                        let _e639 = (_e303 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e639 != 0i) {
                                    phi_4779_ = (_e637.y - (_e639 * i32(floor((f32(_e637.y) / f32(_e639))))));
                                    break;
                                } else {
                                    phi_4779_ = _e637.y;
                                    break;
                                }
                            }
                        }
                        let _e650 = phi_4779_;
                        phi_4781_ = (_e650 >= _e303);
                    }
                    let _e653 = phi_4781_;
                    if _e653 {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4816_ = (_e637.y - (_e303 * i32(floor((f32(_e637.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4816_ = _e637.y;
                                    break;
                                }
                            }
                        }
                        let _e681 = phi_4816_;
                        phi_4819_ = vec2<i32>(_e637.x, ((_e303 - 1i) - _e681));
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e303 != 0i) {
                                    phi_4799_ = (_e637.y - (_e303 * i32(floor((f32(_e637.y) / f32(_e303))))));
                                    break;
                                } else {
                                    phi_4799_ = _e637.y;
                                    break;
                                }
                            }
                        }
                        let _e665 = phi_4799_;
                        phi_4819_ = vec2<i32>(_e637.x, _e665);
                    }
                    let _e687 = phi_4819_;
                    let _e691 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(_e687) & _e148) + _e144));
                    let _e692 = bitcast<i32>(_e209);
                    let _e697 = textureLoad(global_4, vec3<i32>(_e358.x, _e358.y, _e692).xy, _e692);
                    let _e702 = textureLoad(global_4, vec3<i32>(_e469.x, _e469.y, _e692).xy, _e692);
                    let _e707 = textureLoad(global_4, vec3<i32>(_e580.x, _e580.y, _e692).xy, _e692);
                    let _e712 = textureLoad(global_4, vec3<i32>(_e691.x, _e691.y, _e692).xy, _e692);
                    let _e714 = (_e215 - vec2<f32>(_e218));
                    let _e732 = mix((mix(_e697, _e707, vec4(_e714.x)) + ((_e702 - _e697) * _e714.y)), (mix(_e712, _e702, vec4((1f - _e714.x))) + ((_e707 - _e712) * (1f - _e714.y))), vec4(step(1f, (_e714.x + _e714.y))));
                    let _e733 = vec4(_e208);
                    local_2 = select(_e732, _e202, _e733);
                    local_3 = select(_e204, _e732, _e733);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e859 = local_2;
                    phi_3923_ = _e859;
                    let _e862 = local_3;
                    phi_3925_ = _e862;
                    phi_3927_ = (_e206 + 1u);
                }
            }
            if !(_e178) {
                let _e908 = local_4;
                phi_6579_ = _e908;
            } else {
                let _e741 = local;
                let _e743 = local_1;
                phi_6579_ = mix(_e741, _e743, vec4(fract(_e199)));
            }
            let _e746 = phi_6579_;
            phi_6594_ = _e746;
            if ((_e156 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e746.x, _e746.y, _e746.z, select(0f, 1f, ((i32((round((_e746.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e763 = phi_6594_;
            let _e767 = global.member[_e72].member;
            let _e770 = fma(_e763.xyz, _e767.xyz, vec3<f32>(0f, 0f, 0f));
            let _e773 = fma(_e763.w, _e767.w, 0f);
            let _e776 = fma(2.0078433f, step(_e770.x, -0.50392157f), _e770.x);
            let _e782 = fma(2.0078433f, step(_e770.y, -0.50392157f), _e770.y);
            let _e788 = fma(2.0078433f, step(_e770.z, -0.50392157f), _e770.z);
            let _e793 = fma(2.0078433f, step(_e773, -0.50392157f), _e773);
            let _e796 = clamp(fma(-2.0078433f, step(1.5039216f, _e793), _e793), 0f, 1f);
            let _e801 = global.member[_e72].member_5[3i];
            if (_e796 < _e801) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e803 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e776), _e776), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e782), _e782), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e788), _e788), 0f, 1f), _e796);
            let _e813 = vec4<f32>(_e803.x, _e803.y, _e803.z, 0f);
            let _e817 = global_3.member[_e64].member_4;
            phi_11528_ = _e813;
            if (_e817 > 0u) {
                let _e838 = (f32(((_e817 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e813, vec4<f32>((f32(((_e817 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e817 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e817 >> u32(8u)) & 255u)) * 0.003921569f), _e838), vec4(_e838));
            }
            let _e843 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e796);
            phi_11530_ = _e843;
            phi_11531_ = true;
            break;
        }
    }
    let _e845 = phi_11529_;
    let _e847 = phi_11530_;
    let _e849 = phi_11531_;
    if !(_e849) {
        discard;
    }
    global_9 = _e847;
    global_10 = _e845;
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
