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
                local_3 = _e189;
                local_4 = _e187;
                local_7 = _e189;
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
                    switch i32(0u) {
                        default: {
                            let _e291 = (_e288 != 0i);
                            local = _e291;
                            local_1 = _e291;
                            local_2 = _e291;
                            if _e291 {
                                phi_4115_ = (_e284.y - (_e288 * i32(floor((f32(_e284.y) / f32(_e288))))));
                                break;
                            } else {
                                phi_4115_ = _e284.y;
                                break;
                            }
                        }
                    }
                    let _e300 = phi_4115_;
                    let _e307 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e284.x, _e300)) & _e133) + _e129));
                    let _e308 = (_e203 + vec2<i32>(0i, 1i));
                    let _e312 = i32(clamp(f32(_e308.x), 0f, _e215));
                    let _e317 = vec2<i32>(_e312, i32(clamp(f32(_e308.y), 0f, _e229)));
                    phi_4256_ = false;
                    if _e237 {
                        let _e318 = (_e236 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e318 != 0i) {
                                    phi_4254_ = (_e312 - (_e318 * i32(floor((f32(_e312) / f32(_e318))))));
                                    break;
                                } else {
                                    phi_4254_ = _e312;
                                    break;
                                }
                            }
                        }
                        let _e329 = phi_4254_;
                        phi_4256_ = (_e329 >= _e236);
                    }
                    let _e332 = phi_4256_;
                    if _e332 {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4291_ = (_e312 - (_e236 * i32(floor((f32(_e312) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4291_ = _e312;
                                    break;
                                }
                            }
                        }
                        let _e358 = phi_4291_;
                        phi_4294_ = vec2<i32>(((_e236 - 1i) - _e358), _e317.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4274_ = (_e312 - (_e236 * i32(floor((f32(_e312) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4274_ = _e312;
                                    break;
                                }
                            }
                        }
                        let _e343 = phi_4274_;
                        phi_4294_ = vec2<i32>(_e343, _e317.y);
                    }
                    let _e364 = phi_4294_;
                    switch i32(0u) {
                        default: {
                            let _e368 = local;
                            if _e368 {
                                phi_4343_ = (_e364.y - (_e288 * i32(floor((f32(_e364.y) / f32(_e288))))));
                                break;
                            } else {
                                phi_4343_ = _e364.y;
                                break;
                            }
                        }
                    }
                    let _e377 = phi_4343_;
                    let _e384 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e364.x, _e377)) & _e133) + _e129));
                    let _e385 = (_e203 + vec2<i32>(1i, 0i));
                    let _e389 = i32(clamp(f32(_e385.x), 0f, _e215));
                    let _e394 = vec2<i32>(_e389, i32(clamp(f32(_e385.y), 0f, _e229)));
                    phi_4484_ = false;
                    if _e237 {
                        let _e395 = (_e236 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e395 != 0i) {
                                    phi_4482_ = (_e389 - (_e395 * i32(floor((f32(_e389) / f32(_e395))))));
                                    break;
                                } else {
                                    phi_4482_ = _e389;
                                    break;
                                }
                            }
                        }
                        let _e406 = phi_4482_;
                        phi_4484_ = (_e406 >= _e236);
                    }
                    let _e409 = phi_4484_;
                    if _e409 {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4519_ = (_e389 - (_e236 * i32(floor((f32(_e389) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4519_ = _e389;
                                    break;
                                }
                            }
                        }
                        let _e435 = phi_4519_;
                        phi_4522_ = vec2<i32>(((_e236 - 1i) - _e435), _e394.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4502_ = (_e389 - (_e236 * i32(floor((f32(_e389) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4502_ = _e389;
                                    break;
                                }
                            }
                        }
                        let _e420 = phi_4502_;
                        phi_4522_ = vec2<i32>(_e420, _e394.y);
                    }
                    let _e441 = phi_4522_;
                    switch i32(0u) {
                        default: {
                            let _e445 = local_1;
                            if _e445 {
                                phi_4571_ = (_e441.y - (_e288 * i32(floor((f32(_e441.y) / f32(_e288))))));
                                break;
                            } else {
                                phi_4571_ = _e441.y;
                                break;
                            }
                        }
                    }
                    let _e454 = phi_4571_;
                    let _e461 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e441.x, _e454)) & _e133) + _e129));
                    let _e462 = (_e203 + vec2<i32>(1i, 1i));
                    let _e466 = i32(clamp(f32(_e462.x), 0f, _e215));
                    let _e471 = vec2<i32>(_e466, i32(clamp(f32(_e462.y), 0f, _e229)));
                    phi_4712_ = false;
                    if _e237 {
                        let _e472 = (_e236 * 2i);
                        switch i32(0u) {
                            default: {
                                if (_e472 != 0i) {
                                    phi_4710_ = (_e466 - (_e472 * i32(floor((f32(_e466) / f32(_e472))))));
                                    break;
                                } else {
                                    phi_4710_ = _e466;
                                    break;
                                }
                            }
                        }
                        let _e483 = phi_4710_;
                        phi_4712_ = (_e483 >= _e236);
                    }
                    let _e486 = phi_4712_;
                    if _e486 {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4747_ = (_e466 - (_e236 * i32(floor((f32(_e466) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4747_ = _e466;
                                    break;
                                }
                            }
                        }
                        let _e512 = phi_4747_;
                        phi_4750_ = vec2<i32>(((_e236 - 1i) - _e512), _e471.y);
                    } else {
                        switch i32(0u) {
                            default: {
                                if (_e236 != 0i) {
                                    phi_4730_ = (_e466 - (_e236 * i32(floor((f32(_e466) / f32(_e236))))));
                                    break;
                                } else {
                                    phi_4730_ = _e466;
                                    break;
                                }
                            }
                        }
                        let _e497 = phi_4730_;
                        phi_4750_ = vec2<i32>(_e497, _e471.y);
                    }
                    let _e518 = phi_4750_;
                    switch i32(0u) {
                        default: {
                            let _e522 = local_2;
                            if _e522 {
                                phi_4799_ = (_e518.y - (_e288 * i32(floor((f32(_e518.y) / f32(_e288))))));
                                break;
                            } else {
                                phi_4799_ = _e518.y;
                                break;
                            }
                        }
                    }
                    let _e531 = phi_4799_;
                    let _e538 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e518.x, _e531)) & _e133) + _e129));
                    let _e539 = bitcast<i32>(_e194);
                    let _e544 = textureLoad(global_4, vec3<i32>(_e307.x, _e307.y, _e539).xy, _e539);
                    let _e549 = textureLoad(global_4, vec3<i32>(_e384.x, _e384.y, _e539).xy, _e539);
                    let _e554 = textureLoad(global_4, vec3<i32>(_e461.x, _e461.y, _e539).xy, _e539);
                    let _e559 = textureLoad(global_4, vec3<i32>(_e538.x, _e538.y, _e539).xy, _e539);
                    let _e561 = (_e200 - vec2<f32>(_e203));
                    let _e579 = mix((mix(_e544, _e554, vec4(_e561.x)) + ((_e549 - _e544) * _e561.y)), (mix(_e559, _e549, vec4((1f - _e561.x))) + ((_e554 - _e559) * (1f - _e561.y))), vec4(step(1f, (_e561.x + _e561.y))));
                    let _e580 = vec4(_e193);
                    local_5 = select(_e579, _e187, _e580);
                    local_6 = select(_e189, _e579, _e580);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e731 = local_5;
                    phi_3923_ = _e731;
                    let _e734 = local_6;
                    phi_3925_ = _e734;
                    phi_3927_ = (_e191 + 1u);
                }
            }
            if !(_e163) {
                let _e767 = local_7;
                phi_6579_ = _e767;
            } else {
                let _e588 = local_3;
                let _e590 = local_4;
                phi_6579_ = mix(_e588, _e590, vec4(fract(_e184)));
            }
            let _e593 = phi_6579_;
            phi_6594_ = _e593;
            if ((_e141 & 1u) != 0u) {
                phi_6594_ = vec4<f32>(_e593.x, _e593.y, _e593.z, select(0f, 1f, ((i32((round((_e593.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e610 = phi_6594_;
            let _e614 = global.member[_e79].member;
            let _e617 = fma(_e610.xyz, _e70.xyz, vec3<f32>(0f, 0f, 0f));
            let _e619 = fma(0f, 0f, _e610.w);
            let _e621 = fma(2.0078433f, step(_e619, -0.50392157f), _e619);
            let _e626 = fma(2.0078433f, step(_e617.x, -1.0039216f), _e617.x);
            let _e631 = fma(2.0078433f, step(_e617.y, -1.0039216f), _e617.y);
            let _e636 = fma(2.0078433f, step(_e617.z, -1.0039216f), _e617.z);
            let _e642 = fma(_e614.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e626), _e626), fma(-2.0078433f, step(1.0039216f, _e631), _e631), fma(-2.0078433f, step(1.0039216f, _e636), _e636), fma(-2.0078433f, step(1.5039216f, _e621), _e621)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e645 = fma(2.0078433f, step(_e642.x, -0.50392157f), _e642.x);
            let _e651 = fma(2.0078433f, step(_e642.y, -0.50392157f), _e642.y);
            let _e657 = fma(2.0078433f, step(_e642.z, -0.50392157f), _e642.z);
            let _e665 = global.member[_e79].member_4;
            let _e676 = ((((_e665.xyz * _e70.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e645), _e645), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e651), _e651), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e657), _e657), 0f, 1f), f32()).xyz * (1f - _e70.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e680 = vec4<f32>(_e676.x, _e676.y, _e676.z, 1f);
            let _e686 = vec4<f32>(_e680.x, _e680.y, _e680.z, min(0.03137255f, 0.02745098f));
            let _e690 = global_3.member[_e71].member_4;
            phi_11528_ = _e686;
            if (_e690 > 0u) {
                let _e711 = (f32(((_e690 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e686, vec4<f32>((f32(((_e690 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e690 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e690 >> u32(8u)) & 255u)) * 0.003921569f), _e711), vec4(_e711));
            }
            let _e716 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e716;
            phi_11531_ = true;
            break;
        }
    }
    let _e718 = phi_11529_;
    let _e720 = phi_11530_;
    let _e722 = phi_11531_;
    if !(_e722) {
        discard;
    }
    global_9 = _e720;
    global_10 = _e718;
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
