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
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
    @builtin(frag_depth) member_2: f32,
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
var<private> global_12: vec4<f32>;
var<private> global_13: f32 = 0f;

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
    var phi_11572_: vec4<f32>;
    var phi_11573_: vec4<f32>;
    var phi_11574_: vec4<f32>;
    var phi_11575_: f32;
    var phi_11576_: bool;
    var local_9: f32;
    var local_10: vec4<f32>;
    var local_11: vec4<f32>;
    var local_12: vec4<f32>;
    var local_13: f32;

    let _e73 = global_7;
    let _e74 = global_8;
    let _e75 = global_9;
    let _e76 = global_10;
    switch i32(0u) {
        default: {
            let _e79 = dpdx(_e73.z);
            let _e80 = dpdy(_e73.z);
            let _e81 = dpdx(_e74);
            let _e82 = dpdy(_e74);
            let _e86 = global_3.member[_e76].member;
            if (_e73.z > 0.9980469f) {
                phi_11573_ = vec4<f32>();
                phi_11574_ = vec4<f32>();
                phi_11575_ = 0f;
                phi_11576_ = false;
                break;
            }
            let _e93 = global_5.member_1[1i];
            let _e95 = max(_e73.z, 0f);
            let _e97 = global_6.member_1;
            let _e98 = (_e97 != 0u);
            let _e102 = global.member[_e86].member_7;
            phi_586_ = false;
            if (_e102 != 0i) {
                phi_586_ = !(_e98);
            }
            let _e106 = phi_586_;
            let _e107 = select(((abs(_e79) + abs(_e80)) * _e93), 0f, _e106);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e98 {
                phi_593_ = (_e95 + _e107);
            } else {
                phi_593_ = (_e95 - _e107);
            }
            let _e111 = phi_593_;
            phi_595_ = _e111;
            phi_598_ = 0u;
            loop {
                let _e113 = phi_595_;
                let _e115 = phi_598_;
                local_13 = _e113;
                if (_e115 < 4u) {
                    let _e121 = (0.0005f / f32((1u << u32((_e115 & 31u)))));
                    let _e123 = local[_e115];
                    if (_e115 < 3u) {
                        let _e127 = local[(_e115 + 1u)];
                        phi_616_ = _e127;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e129 = phi_616_;
                    phi_621_ = false;
                    if _e98 {
                        phi_621_ = ((_e95 + _e121) >= _e123);
                    }
                    let _e133 = phi_621_;
                    if _e133 {
                        phi_596_ = max(_e113, min((_e95 + _e121), bitcast<f32>((bitcast<u32>(_e129) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e98) {
                            phi_630_ = ((_e95 - _e121) < _e129);
                        }
                        let _e138 = phi_630_;
                        phi_636_ = _e113;
                        if _e138 {
                            phi_636_ = min(_e113, max((_e95 - _e121), _e123));
                        }
                        let _e143 = phi_636_;
                        phi_596_ = _e143;
                    }
                    let _e151 = phi_596_;
                    local_9 = _e151;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e654 = local_9;
                    phi_595_ = _e654;
                    phi_598_ = (_e115 + 1u);
                }
            }
            let _e156 = global_3.member[_e76].member_2;
            let _e160 = global_1.member[_e156].member_5;
            let _e164 = global_1.member[_e156].member_6;
            let _e168 = global_1.member[_e156].member_7;
            let _e172 = global_1.member[_e156].member_8;
            let _e176 = global_1.member[_e156].member_9;
            let _e180 = global_1.member[_e156].member_10;
            let _e184 = global_1.member[_e156].member_11;
            let _e188 = global_1.member[_e156].member_12;
            let _e189 = global_3.member[_e76].member_2;
            let _e193 = global_2.member[_e189].member;
            let _e197 = global_2.member[_e189].member_1;
            let _e201 = global_2.member[_e189].member_2;
            let _e205 = global_2.member[_e189].member_3;
            let _e209 = global_2.member[_e189].member_4;
            let _e213 = global_2.member[_e189].member_6;
            let _e218 = ((_e74 * 1f) * vec2<f32>(_e168, _e172));
            phi_3844_ = _e218;
            if !(((_e213 & 2u) != 0u)) {
                phi_3844_ = (round((_e218 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
            }
            let _e224 = phi_3844_;
            phi_3850_ = _e224;
            if ((_e213 & 32u) != 0u) {
                phi_3850_ = (_e224 + vec2<f32>(0.5f, 0.5f));
            }
            let _e229 = phi_3850_;
            let _e235 = ((_e213 & 16u) != 0u);
            if _e235 {
                let _e236 = (_e81 * _e197);
                let _e237 = (_e82 * _e197);
                let _e242 = fma(0.5f, log2(max(dot(_e236, _e236), dot(_e237, _e237))), -0.25f);
                let _e244 = (_e209.z - 1f);
                let _e245 = floor(_e242);
                phi_3955_ = u32(min(_e245, _e244));
                phi_3956_ = u32(min((_e245 + 1f), _e244));
                phi_3957_ = _e242;
            } else {
                phi_3955_ = 0u;
                phi_3956_ = 0u;
                phi_3957_ = f32();
            }
            let _e252 = phi_3955_;
            let _e254 = phi_3956_;
            let _e256 = phi_3957_;
            phi_3967_ = vec4<f32>();
            phi_3969_ = vec4<f32>();
            phi_3971_ = 0u;
            loop {
                let _e259 = phi_3967_;
                let _e261 = phi_3969_;
                let _e263 = phi_3971_;
                local_7 = _e261;
                local_8 = _e259;
                local_12 = _e261;
                if (_e263 < select(1u, 2u, _e235)) {
                    let _e265 = (_e263 == 0u);
                    let _e266 = select(_e254, _e252, _e265);
                    let _e271 = vec2(f32((1u << u32((_e266 & 31u)))));
                    let _e272 = (fma(_e229, _e197, ((vec2<f32>(_e176, _e180) * _e193) * vec2<f32>(-0.25f, -0.25f))) / _e271);
                    let _e273 = (_e197 / _e271);
                    let _e275 = vec2<i32>(floor(_e272));
                    let _e287 = (fma(round((_e273.x * _e184)), 0.25f, (round((_e273.x * _e176)) * -0.25f)) + round((_e273.x - 1f)));
                    let _e289 = i32(clamp(f32(_e275.x), 0f, _e287));
                    let _e301 = (fma(round((_e273.y * _e188)), 0.25f, (round((_e273.y * _e180)) * -0.25f)) + round((_e273.y - 1f)));
                    let _e303 = i32(clamp(f32(_e275.y), 0f, _e301));
                    let _e307 = i32(round((f32(_e160) * _e273.x)));
                    switch i32(0u) {
                        default: {
                            let _e309 = (_e307 != 0i);
                            local_1 = _e309;
                            local_3 = _e309;
                            local_5 = _e309;
                            if _e309 {
                                phi_4090_ = (_e289 - (_e307 * i32(floor((f32(_e289) / f32(_e307))))));
                                break;
                            } else {
                                phi_4090_ = _e289;
                                break;
                            }
                        }
                    }
                    let _e318 = phi_4090_;
                    let _e322 = i32(round((f32(_e164) * _e273.y)));
                    switch i32(0u) {
                        default: {
                            let _e324 = (_e322 != 0i);
                            local_2 = _e324;
                            local_4 = _e324;
                            local_6 = _e324;
                            if _e324 {
                                phi_4159_ = (_e303 - (_e322 * i32(floor((f32(_e303) / f32(_e322))))));
                                break;
                            } else {
                                phi_4159_ = _e303;
                                break;
                            }
                        }
                    }
                    let _e333 = phi_4159_;
                    let _e338 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e318, _e333)) & _e205) + _e201));
                    let _e339 = (_e275 + vec2<i32>(0i, 1i));
                    let _e343 = i32(clamp(f32(_e339.x), 0f, _e287));
                    let _e347 = i32(clamp(f32(_e339.y), 0f, _e301));
                    switch i32(0u) {
                        default: {
                            let _e350 = local_1;
                            if _e350 {
                                phi_4318_ = (_e343 - (_e307 * i32(floor((f32(_e343) / f32(_e307))))));
                                break;
                            } else {
                                phi_4318_ = _e343;
                                break;
                            }
                        }
                    }
                    let _e359 = phi_4318_;
                    switch i32(0u) {
                        default: {
                            let _e362 = local_2;
                            if _e362 {
                                phi_4387_ = (_e347 - (_e322 * i32(floor((f32(_e347) / f32(_e322))))));
                                break;
                            } else {
                                phi_4387_ = _e347;
                                break;
                            }
                        }
                    }
                    let _e371 = phi_4387_;
                    let _e376 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e359, _e371)) & _e205) + _e201));
                    let _e377 = (_e275 + vec2<i32>(1i, 0i));
                    let _e381 = i32(clamp(f32(_e377.x), 0f, _e287));
                    let _e385 = i32(clamp(f32(_e377.y), 0f, _e301));
                    switch i32(0u) {
                        default: {
                            let _e388 = local_3;
                            if _e388 {
                                phi_4546_ = (_e381 - (_e307 * i32(floor((f32(_e381) / f32(_e307))))));
                                break;
                            } else {
                                phi_4546_ = _e381;
                                break;
                            }
                        }
                    }
                    let _e397 = phi_4546_;
                    switch i32(0u) {
                        default: {
                            let _e400 = local_4;
                            if _e400 {
                                phi_4615_ = (_e385 - (_e322 * i32(floor((f32(_e385) / f32(_e322))))));
                                break;
                            } else {
                                phi_4615_ = _e385;
                                break;
                            }
                        }
                    }
                    let _e409 = phi_4615_;
                    let _e414 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e397, _e409)) & _e205) + _e201));
                    let _e415 = (_e275 + vec2<i32>(1i, 1i));
                    let _e419 = i32(clamp(f32(_e415.x), 0f, _e287));
                    let _e423 = i32(clamp(f32(_e415.y), 0f, _e301));
                    switch i32(0u) {
                        default: {
                            let _e426 = local_5;
                            if _e426 {
                                phi_4774_ = (_e419 - (_e307 * i32(floor((f32(_e419) / f32(_e307))))));
                                break;
                            } else {
                                phi_4774_ = _e419;
                                break;
                            }
                        }
                    }
                    let _e435 = phi_4774_;
                    switch i32(0u) {
                        default: {
                            let _e438 = local_6;
                            if _e438 {
                                phi_4843_ = (_e423 - (_e322 * i32(floor((f32(_e423) / f32(_e322))))));
                                break;
                            } else {
                                phi_4843_ = _e423;
                                break;
                            }
                        }
                    }
                    let _e447 = phi_4843_;
                    let _e452 = bitcast<vec2<i32>>(((bitcast<vec2<u32>>(vec2<i32>(_e435, _e447)) & _e205) + _e201));
                    let _e453 = bitcast<i32>(_e266);
                    let _e458 = textureLoad(global_4, vec3<i32>(_e338.x, _e338.y, _e453).xy, _e453);
                    let _e463 = textureLoad(global_4, vec3<i32>(_e376.x, _e376.y, _e453).xy, _e453);
                    let _e468 = textureLoad(global_4, vec3<i32>(_e414.x, _e414.y, _e453).xy, _e453);
                    let _e473 = textureLoad(global_4, vec3<i32>(_e452.x, _e452.y, _e453).xy, _e453);
                    let _e475 = (_e272 - vec2<f32>(_e275));
                    let _e493 = mix((mix(_e458, _e468, vec4(_e475.x)) + ((_e463 - _e458) * _e475.y)), (mix(_e473, _e463, vec4((1f - _e475.x))) + ((_e468 - _e473) * (1f - _e475.y))), vec4(step(1f, (_e475.x + _e475.y))));
                    let _e494 = vec4(_e265);
                    local_10 = select(_e493, _e259, _e494);
                    local_11 = select(_e261, _e493, _e494);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e668 = local_10;
                    phi_3967_ = _e668;
                    let _e671 = local_11;
                    phi_3969_ = _e671;
                    phi_3971_ = (_e263 + 1u);
                }
            }
            if !(_e235) {
                let _e691 = local_12;
                phi_6623_ = _e691;
            } else {
                let _e502 = local_7;
                let _e504 = local_8;
                phi_6623_ = mix(_e502, _e504, vec4(fract(_e256)));
            }
            let _e507 = phi_6623_;
            phi_6638_ = _e507;
            if ((_e213 & 1u) != 0u) {
                phi_6638_ = vec4<f32>(_e507.x, _e507.y, _e507.z, select(0f, 1f, ((i32((round((_e507.w * 255f)) % 8f)) & 4i) != 0i)));
            }
            let _e524 = phi_6638_;
            let _e528 = global.member[_e86].member;
            let _e531 = fma(_e524.xyz, _e75.xyz, vec3<f32>(0f, 0f, 0f));
            let _e533 = fma(0f, 0f, _e524.w);
            let _e535 = fma(2.0078433f, step(_e533, -0.50392157f), _e533);
            let _e537 = fma(-2.0078433f, step(1.5039216f, _e535), _e535);
            let _e540 = fma(2.0078433f, step(_e531.x, -0.50392157f), _e531.x);
            let _e545 = fma(2.0078433f, step(_e531.y, -0.50392157f), _e531.y);
            let _e550 = fma(2.0078433f, step(_e531.z, -0.50392157f), _e531.z);
            let _e556 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e540), _e540), fma(-2.0078433f, step(1.5039216f, _e545), _e545), fma(-2.0078433f, step(1.5039216f, _e550), _e550), _e537).xyz, _e528.xyz, vec3<f32>(0f, 0f, 0f));
            let _e557 = fma(0f, 0f, _e537);
            let _e560 = fma(2.0078433f, step(_e556.x, -0.50392157f), _e556.x);
            let _e566 = fma(2.0078433f, step(_e556.y, -0.50392157f), _e556.y);
            let _e572 = fma(2.0078433f, step(_e556.z, -0.50392157f), _e556.z);
            let _e577 = fma(2.0078433f, step(_e557, -0.50392157f), _e557);
            let _e581 = clamp(fma(-2.0078433f, step(1.5039216f, _e577), _e577), 0f, 1f);
            let _e585 = global.member[_e86].member_4;
            let _e596 = ((((_e585.xyz * _e75.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e560), _e560), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e566), _e566), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e572), _e572), 0f, 1f), _e577).xyz * (1f - _e75.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e600 = vec4<f32>(_e596.x, _e596.y, _e596.z, _e581);
            let _e610 = vec4<f32>(_e600.x, _e600.y, _e600.z, 0f);
            let _e614 = global_3.member[_e76].member_4;
            phi_11572_ = _e610;
            if (_e614 > 0u) {
                let _e635 = (f32(((_e614 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e610, vec4<f32>((f32(((_e614 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e614 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e614 >> u32(8u)) & 255u)) * 0.003921569f), _e635), vec4(_e635));
            }
            let _e640 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e581);
            phi_11574_ = _e640;
            let _e698 = local_13;
            phi_11575_ = _e698;
            phi_11576_ = true;
            break;
        }
    }
    let _e642 = phi_11573_;
    let _e644 = phi_11574_;
    let _e646 = phi_11575_;
    let _e648 = phi_11576_;
    if !(_e648) {
        discard;
    }
    global_11 = _e644;
    global_12 = _e642;
    global_13 = _e646;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e11 = global_11;
    let _e12 = global_12;
    let _e13 = global_13;
    return FragmentOutput(_e11, _e12, _e13);
}
