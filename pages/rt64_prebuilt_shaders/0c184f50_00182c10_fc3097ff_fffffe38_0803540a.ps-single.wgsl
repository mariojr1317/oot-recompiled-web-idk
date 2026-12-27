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

struct type_29 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
}

struct type_31 {
    member: u32,
    member_1: u32,
    member_2: u32,
    member_3: u32,
    member_4: vec2<f32>,
    member_5: vec2<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @builtin(frag_depth) member_1: f32,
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
@group(3) @binding(0)
var<uniform> global_5: type_29;
var<immediate> global_6: type_31;
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;
var<private> global_12: f32 = 0f;

fn function_() {
    var local: array<f32, 4>;
    var phi_586_: bool;
    var phi_593_: f32;
    var phi_595_: f32;
    var phi_598_: u32;
    var phi_616_: f32;
    var phi_621_: bool;
    var phi_630_: bool;
    var phi_636_: f32;
    var phi_596_: f32;
    var phi_3844_: vec2<f32>;
    var phi_3850_: vec2<f32>;
    var phi_3955_: u32;
    var phi_3956_: u32;
    var phi_3957_: f32;
    var phi_3967_: vec4<f32>;
    var phi_3969_: vec4<f32>;
    var phi_3971_: u32;
    var phi_4090_: i32;
    var phi_4159_: i32;
    var local_1: bool;
    var phi_4318_: i32;
    var local_2: bool;
    var phi_4387_: i32;
    var local_3: bool;
    var phi_4546_: i32;
    var local_4: bool;
    var phi_4615_: i32;
    var local_5: bool;
    var phi_4774_: i32;
    var local_6: bool;
    var phi_4843_: i32;
    var local_7: vec4<f32>;
    var local_8: vec4<f32>;
    var phi_6623_: vec4<f32>;
    var phi_6638_: vec4<f32>;
    var phi_11577_: vec4<f32>;
    var phi_11578_: vec4<f32>;
    var phi_11579_: f32;
    var phi_11580_: bool;
    var local_9: f32;
    var local_10: vec4<f32>;
    var local_11: vec4<f32>;
    var local_12: vec4<f32>;
    var local_13: f32;

    let _e69 = global_7;
    let _e70 = global_8;
    let _e71 = global_10;
    switch i32(0u) {
        default: {
            let _e74 = dpdx(_e69.z);
            let _e75 = dpdy(_e69.z);
            let _e76 = dpdx(_e70);
            let _e77 = dpdy(_e70);
            let _e81 = global_3.member[_e71].member;
            if (_e69.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e88 = global_5.member_1[1i];
            let _e90 = max(_e69.z, 0f);
            let _e92 = global_6.member_1;
            let _e93 = (_e92 != 0u);
            let _e97 = global.member[_e81].member_7;
            phi_586_ = false;
            if (_e97 != 0i) {
                phi_586_ = !(_e93);
            }
            let _e101 = phi_586_;
            let _e102 = select(((abs(_e74) + abs(_e75)) * _e88), 0f, _e101);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e93 {
                phi_593_ = (_e90 + _e102);
            } else {
                phi_593_ = (_e90 - _e102);
            }
            let _e106 = phi_593_;
            phi_595_ = _e106;
            phi_598_ = 0u;
            loop {
                let _e108 = phi_595_;
                let _e110 = phi_598_;
                local_13 = _e108;
                if (_e110 < 4u) {
                    let _e116 = (0.0005f / f32((1u << u32((_e110 & 31u)))));
                    let _e118 = local[_e110];
                    if (_e110 < 3u) {
                        let _e122 = local[(_e110 + 1u)];
                        phi_616_ = _e122;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e124 = phi_616_;
                    phi_621_ = false;
                    if _e93 {
                        phi_621_ = ((_e90 + _e116) >= _e118);
                    }
                    let _e128 = phi_621_;
                    if _e128 {
                        phi_596_ = max(_e108, min((_e90 + _e116), bitcast<f32>((bitcast<u32>(_e124) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e93) {
                            phi_630_ = ((_e90 - _e116) < _e124);
                        }
                        let _e133 = phi_630_;
                        phi_636_ = _e108;
                        if _e133 {
                            phi_636_ = min(_e108, max((_e90 - _e116), _e118));
                        }
                        let _e138 = phi_636_;
                        phi_596_ = _e138;
                    }
                    let _e146 = phi_596_;
                    local_9 = _e146;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e623 = local_9;
                    phi_595_ = _e623;
                    phi_598_ = (_e110 + 1u);
                }
            }
            let _e151 = global_3.member[_e71].member_2;
            let _e155 = global_1.member[_e151].member_5;
            let _e159 = global_1.member[_e151].member_6;
            let _e163 = global_1.member[_e151].member_7;
            let _e167 = global_1.member[_e151].member_8;
            let _e171 = global_1.member[_e151].member_9;
            let _e175 = global_1.member[_e151].member_10;
            let _e179 = global_1.member[_e151].member_11;
            let _e183 = global_1.member[_e151].member_12;
            let _e184 = global_3.member[_e71].member_2;
            let _e188 = global_2.member[_e184].member;
            let _e192 = global_2.member[_e184].member_1;
            let _e196 = global_2.member[_e184].member_2;
            let _e200 = global_2.member[_e184].member_3;
            let _e204 = global_2.member[_e184].member_4;
            let _e208 = global_2.member[_e184].member_6;
            let _e213 = ((_e70 * 1f) * vec2<f32>(_e163, _e167));
            phi_3844_ = _e213;
            if !(((_e208 & 2u) != 0u)) {
                phi_3844_ = (round((_e213 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e219 = phi_3844_;
            phi_3850_ = _e219;
            if ((_e208 & 32u) != 0u) {
                phi_3850_ = (_e219 + vec2<f32>(0.5f, 0.5f));
            }
            let _e224 = phi_3850_;
            let _e230 = ((_e208 & 16u) != 0u);
            if _e230 {
                let _e231 = (_e76 * _e192);
                let _e232 = (_e77 * _e192);
                let _e237 = fma(0.5f, log2(max(dot(_e231, _e231), dot(_e232, _e232))), -0.25f);
                let _e239 = (_e204.z - 1f);
                let _e240 = floor(_e237);
                phi_3955_ = u32(min(_e240, _e239));
                phi_3956_ = u32(min((_e240 + 1f), _e239));
                phi_3957_ = _e237;
            } else {
                phi_3955_ = 0u;
                phi_3956_ = 0u;
                phi_3957_ = f32();
            }
            let _e247 = phi_3955_;
            let _e249 = phi_3956_;
            let _e251 = phi_3957_;
            phi_3967_ = vec4<f32>();
            phi_3969_ = vec4<f32>();
            phi_3971_ = 0u;
            loop {
                let _e254 = phi_3967_;
                let _e256 = phi_3969_;
                let _e258 = phi_3971_;
                local_7 = _e256;
                local_8 = _e254;
                local_12 = _e256;
                if (_e258 < select(1u, 2u, _e230)) {
                    let _e260 = (_e258 == 0u);
                    let _e261 = select(_e249, _e247, _e260);
                    let _e266 = vec2(f32((1u << u32((_e261 & 31u)))));
                    let _e267 = (fma(_e224, _e192, ((vec2<f32>(_e171, _e175) * _e188) * vec2<f32>(-0.25f, -0.25f))) / _e266);
                    let _e268 = (_e192 / _e266);
                    let _e270 = vec2<i32>(floor(_e267));
                    let _e282 = (fma(round((_e268.x * _e179)), 0.25f, (round((_e268.x * _e171)) * -0.25f)) + round((_e268.x - 1f)));
                    let _e284 = i32(clamp(f32(_e270.x), 0f, _e282));
                    let _e296 = (fma(round((_e268.y * _e183)), 0.25f, (round((_e268.y * _e175)) * -0.25f)) + round((_e268.y - 1f)));
                    let _e298 = i32(clamp(f32(_e270.y), 0f, _e296));
                    let _e302 = i32(round((f32(_e155) * _e268.x)));
                    switch i32(0u) {
                        default: {
                            let _e304 = (_e302 != 0i);
                            local_1 = _e304;
                            local_3 = _e304;
                            local_5 = _e304;
                            if _e304 {
                                phi_4090_ = (_e284 - (_e302 * i32(floor((f32(_e284) / f32(_e302))))));
                                break;
                            } else {
                                phi_4090_ = _e284;
                                break;
                            }
                        }
                    }
                    let _e313 = phi_4090_;
                    let _e317 = i32(round((f32(_e159) * _e268.y)));
                    switch i32(0u) {
                        default: {
                            let _e319 = (_e317 != 0i);
                            local_2 = _e319;
                            local_4 = _e319;
                            local_6 = _e319;
                            if _e319 {
                                phi_4159_ = (_e298 - (_e317 * i32(floor((f32(_e298) / f32(_e317))))));
                                break;
                            } else {
                                phi_4159_ = _e298;
                                break;
                            }
                        }
                    }
                    let _e328 = phi_4159_;
                    let _e333 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e313, _e328)) & _e200) + _e196));
                    let _e334 = (_e270 + vec2<i32>(0i, 1i));
                    let _e338 = i32(clamp(f32(_e334.x), 0f, _e282));
                    let _e342 = i32(clamp(f32(_e334.y), 0f, _e296));
                    switch i32(0u) {
                        default: {
                            let _e345 = local_1;
                            if _e345 {
                                phi_4318_ = (_e338 - (_e302 * i32(floor((f32(_e338) / f32(_e302))))));
                                break;
                            } else {
                                phi_4318_ = _e338;
                                break;
                            }
                        }
                    }
                    let _e354 = phi_4318_;
                    switch i32(0u) {
                        default: {
                            let _e357 = local_2;
                            if _e357 {
                                phi_4387_ = (_e342 - (_e317 * i32(floor((f32(_e342) / f32(_e317))))));
                                break;
                            } else {
                                phi_4387_ = _e342;
                                break;
                            }
                        }
                    }
                    let _e366 = phi_4387_;
                    let _e371 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e354, _e366)) & _e200) + _e196));
                    let _e372 = (_e270 + vec2<i32>(1i, 0i));
                    let _e376 = i32(clamp(f32(_e372.x), 0f, _e282));
                    let _e380 = i32(clamp(f32(_e372.y), 0f, _e296));
                    switch i32(0u) {
                        default: {
                            let _e383 = local_3;
                            if _e383 {
                                phi_4546_ = (_e376 - (_e302 * i32(floor((f32(_e376) / f32(_e302))))));
                                break;
                            } else {
                                phi_4546_ = _e376;
                                break;
                            }
                        }
                    }
                    let _e392 = phi_4546_;
                    switch i32(0u) {
                        default: {
                            let _e395 = local_4;
                            if _e395 {
                                phi_4615_ = (_e380 - (_e317 * i32(floor((f32(_e380) / f32(_e317))))));
                                break;
                            } else {
                                phi_4615_ = _e380;
                                break;
                            }
                        }
                    }
                    let _e404 = phi_4615_;
                    let _e409 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e392, _e404)) & _e200) + _e196));
                    let _e410 = (_e270 + vec2<i32>(1i, 1i));
                    let _e414 = i32(clamp(f32(_e410.x), 0f, _e282));
                    let _e418 = i32(clamp(f32(_e410.y), 0f, _e296));
                    switch i32(0u) {
                        default: {
                            let _e421 = local_5;
                            if _e421 {
                                phi_4774_ = (_e414 - (_e302 * i32(floor((f32(_e414) / f32(_e302))))));
                                break;
                            } else {
                                phi_4774_ = _e414;
                                break;
                            }
                        }
                    }
                    let _e430 = phi_4774_;
                    switch i32(0u) {
                        default: {
                            let _e433 = local_6;
                            if _e433 {
                                phi_4843_ = (_e418 - (_e317 * i32(floor((f32(_e418) / f32(_e317))))));
                                break;
                            } else {
                                phi_4843_ = _e418;
                                break;
                            }
                        }
                    }
                    let _e442 = phi_4843_;
                    let _e447 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e430, _e442)) & _e200) + _e196));
                    let _e448 = bitcast<i32>(_e261);
                    let _e453 = textureLoad(global_4, vec3<i32>(_e333.x, _e333.y, _e448).xy, _e448);
                    let _e458 = textureLoad(global_4, vec3<i32>(_e371.x, _e371.y, _e448).xy, _e448);
                    let _e463 = textureLoad(global_4, vec3<i32>(_e409.x, _e409.y, _e448).xy, _e448);
                    let _e468 = textureLoad(global_4, vec3<i32>(_e447.x, _e447.y, _e448).xy, _e448);
                    let _e470 = (_e267 - vec2<f32>(_e270));
                    let _e488 = mix((mix(_e453, _e463, vec4(_e470.x)) + ((_e458 - _e453) * _e470.y)), (mix(_e468, _e458, vec4((1f - _e470.x))) + ((_e463 - _e468) * (1f - _e470.y))), vec4(step(1f, (_e470.x + _e470.y))));
                    let _e489 = vec4(_e260);
                    local_10 = select(_e488, _e254, _e489);
                    local_11 = select(_e256, _e488, _e489);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e637 = local_10;
                    phi_3967_ = _e637;
                    let _e640 = local_11;
                    phi_3969_ = _e640;
                    phi_3971_ = (_e258 + 1u);
                }
            }
            if !(_e230) {
                let _e660 = local_12;
                phi_6623_ = _e660;
            } else {
                let _e497 = local_7;
                let _e499 = local_8;
                phi_6623_ = mix(_e497, _e499, vec4(fract(_e251)));
            }
            let _e502 = phi_6623_;
            phi_6638_ = _e502;
            if ((_e208 & 1u) != 0u) {
                phi_6638_ = vec4<f32>(_e502.x, _e502.y, _e502.z, select(0f, 1f, ((i32((round((_e502.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e519 = phi_6638_;
            let _e523 = global.member[_e81].member;
            let _e526 = fma(_e523.xyz, _e519.xyz, vec3<f32>(0f, 0f, 0f));
            let _e529 = fma(_e519.w, _e523.w, 0f);
            let _e531 = fma(2.0078433f, step(_e529, -0.50392157f), _e529);
            let _e533 = fma(-2.0078433f, step(1.5039216f, _e531), _e531);
            let _e536 = fma(2.0078433f, step(_e526.x, -0.50392157f), _e526.x);
            let _e541 = fma(2.0078433f, step(_e526.y, -0.50392157f), _e526.y);
            let _e546 = fma(2.0078433f, step(_e526.z, -0.50392157f), _e526.z);
            let _e551 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e536), _e536), fma(-2.0078433f, step(1.5039216f, _e541), _e541), fma(-2.0078433f, step(1.5039216f, _e546), _e546), _e533).xyz);
            let _e552 = fma(0f, 0f, _e533);
            let _e555 = fma(2.0078433f, step(_e551.x, -0.50392157f), _e551.x);
            let _e561 = fma(2.0078433f, step(_e551.y, -0.50392157f), _e551.y);
            let _e567 = fma(2.0078433f, step(_e551.z, -0.50392157f), _e551.z);
            let _e572 = fma(2.0078433f, step(_e552, -0.50392157f), _e552);
            let _e575 = clamp(fma(-2.0078433f, step(1.5039216f, _e572), _e572), 0f, 1f);
            let _e576 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e555), _e555), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e561), _e561), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e567), _e567), 0f, 1f), _e575);
            let _e581 = vec4<f32>(_e576.x, _e576.y, _e576.z, _e575);
            let _e585 = global_3.member[_e71].member_4;
            phi_11577_ = _e581;
            if (_e585 > 0u) {
                let _e606 = (f32(((_e585 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e581, vec4<f32>((f32(((_e585 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e585 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e585 >> u32(8u)) & 255u)) * 0.003921569f), _e606), vec4(_e606));
            }
            let _e611 = phi_11577_;
            phi_11578_ = _e611;
            let _e666 = local_13;
            phi_11579_ = _e666;
            phi_11580_ = true;
            break;
        }
    }
    let _e613 = phi_11578_;
    let _e615 = phi_11579_;
    let _e617 = phi_11580_;
    if !(_e617) {
        discard;
    }
    global_11 = _e613;
    global_12 = _e615;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e10 = global_11;
    let _e11 = global_12;
    return FragmentOutput(_e10, _e11);
}
