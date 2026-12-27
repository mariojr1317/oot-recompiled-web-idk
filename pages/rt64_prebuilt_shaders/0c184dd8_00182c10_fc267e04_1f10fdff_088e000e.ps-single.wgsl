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

struct type_30 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
}

struct type_32 {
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
@group(1) @binding(1)
var global_5: texture_2d<f32>;
@group(1) @binding(8)
var global_6: sampler;
@group(1) @binding(9)
var global_7: sampler;
@group(3) @binding(0)
var<uniform> global_8: type_30;
var<immediate> global_9: type_32;
var<private> global_10: vec4<f32>;
var<private> global_11: vec2<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: u32;
var<private> global_14: vec4<f32>;
var<private> global_15: f32 = 0f;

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
    var phi_3967_: vec4<f32>;
    var phi_3969_: vec4<f32>;
    var phi_3971_: u32;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var phi_6623_: vec4<f32>;
    var phi_6639_: vec4<f32>;
    var local_3: vec2<f32>;
    var phi_6739_: vec2<f32>;
    var phi_6752_: vec2<f32>;
    var phi_6868_: vec4<f32>;
    var phi_6870_: vec4<f32>;
    var phi_6872_: u32;
    var local_4: vec4<f32>;
    var local_5: vec4<f32>;
    var phi_9524_: vec4<f32>;
    var phi_9540_: vec4<f32>;
    var phi_11577_: vec4<f32>;
    var phi_11578_: vec4<f32>;
    var phi_11579_: f32;
    var phi_11580_: bool;
    var local_6: f32;
    var local_7: vec4<f32>;
    var local_8: vec4<f32>;
    var local_9: f32;

    let _e67 = global_10;
    let _e68 = global_11;
    let _e69 = global_12;
    let _e70 = global_13;
    switch i32(0u) {
        default: {
            let _e73 = dpdx(_e67.z);
            let _e74 = dpdy(_e67.z);
            let _e75 = dpdx(_e68);
            let _e76 = dpdy(_e68);
            let _e80 = global_3.member[_e70].member;
            if (_e67.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e87 = global_8.member_1[1i];
            let _e89 = max(_e67.z, 0f);
            let _e91 = global_9.member_1;
            let _e92 = (_e91 != 0u);
            let _e96 = global.member[_e80].member_7;
            phi_586_ = false;
            if (_e96 != 0i) {
                phi_586_ = !(_e92);
            }
            let _e100 = phi_586_;
            let _e101 = select(((abs(_e73) + abs(_e74)) * _e87), 0f, _e100);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e92 {
                phi_593_ = (_e89 + _e101);
            } else {
                phi_593_ = (_e89 - _e101);
            }
            let _e105 = phi_593_;
            phi_595_ = _e105;
            phi_598_ = 0u;
            loop {
                let _e107 = phi_595_;
                let _e109 = phi_598_;
                local_9 = _e107;
                if (_e109 < 4u) {
                    let _e115 = (0.0005f / f32((1u << u32((_e109 & 31u)))));
                    let _e117 = local[_e109];
                    if (_e109 < 3u) {
                        let _e121 = local[(_e109 + 1u)];
                        phi_616_ = _e121;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e123 = phi_616_;
                    phi_621_ = false;
                    if _e92 {
                        phi_621_ = ((_e89 + _e115) >= _e117);
                    }
                    let _e127 = phi_621_;
                    if _e127 {
                        phi_596_ = max(_e107, min((_e89 + _e115), bitcast<f32>((bitcast<u32>(_e123) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e92) {
                            phi_630_ = ((_e89 - _e115) < _e123);
                        }
                        let _e132 = phi_630_;
                        phi_636_ = _e107;
                        if _e132 {
                            phi_636_ = min(_e107, max((_e89 - _e115), _e117));
                        }
                        let _e137 = phi_636_;
                        phi_596_ = _e137;
                    }
                    let _e145 = phi_596_;
                    local_6 = _e145;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e581 = local_6;
                    phi_595_ = _e581;
                    phi_598_ = (_e109 + 1u);
                }
            }
            let _e150 = global_3.member[_e70].member_2;
            let _e154 = global_1.member[_e150].member_7;
            let _e158 = global_1.member[_e150].member_8;
            let _e162 = global_1.member[_e150].member_9;
            let _e166 = global_1.member[_e150].member_10;
            let _e167 = global_3.member[_e70].member_2;
            let _e171 = global_2.member[_e167].member;
            let _e175 = global_2.member[_e167].member_1;
            let _e179 = global_2.member[_e167].member_4;
            let _e183 = global_2.member[_e167].member_6;
            switch i32(0u) {
                default: {
                    let _e187 = (_e68 * 1f);
                    let _e189 = (_e187 * vec2<f32>(_e154, _e158));
                    phi_3844_ = _e189;
                    local_3 = _e187;
                    if !(((_e183 & 2u) != 0u)) {
                        phi_3844_ = (round((_e189 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e195 = phi_3844_;
                    phi_3850_ = _e195;
                    if ((_e183 & 32u) != 0u) {
                        phi_3850_ = (_e195 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e200 = phi_3850_;
                    let _e204 = fma(_e200, _e175, ((vec2<f32>(_e162, _e166) * _e171) * vec2<f32>(-0.25f, -0.25f)));
                    let _e206 = ((_e183 & 16u) != 0u);
                    if _e206 {
                        let _e207 = _e179.xy;
                        let _e209 = (_e207 / _e175);
                        let _e212 = textureSampleGrad(global_4, global_6, (_e204 / _e207), (_e75 / _e209), (_e76 / _e209));
                        phi_6639_ = _e212;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e215 = phi_3967_;
                        let _e217 = phi_3969_;
                        let _e219 = phi_3971_;
                        local_1 = _e217;
                        local_2 = _e215;
                        local_7 = _e217;
                        if (_e219 < select(1u, 2u, _e206)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e223 = vec2<i32>(floor(_e204));
                            let _e225 = vec2<i32>(_e179.xy);
                            let _e226 = (vec2<i32>(1i, 1i) * _e225);
                            let _e229 = (((_e223 % _e226) + _e226) % _e226);
                            let _e231 = (_e226 - vec2<i32>(1i, 1i));
                            let _e233 = select((_e231 - _e229), _e229, (_e229 < _e225));
                            let _e237 = ((((_e223 + vec2<i32>(0i, 1i)) % _e226) + _e226) % _e226);
                            let _e240 = select((_e231 - _e237), _e237, (_e237 < _e225));
                            let _e244 = ((((_e223 + vec2<i32>(1i, 0i)) % _e226) + _e226) % _e226);
                            let _e247 = select((_e231 - _e244), _e244, (_e244 < _e225));
                            let _e251 = ((((_e223 + vec2<i32>(1i, 1i)) % _e226) + _e226) % _e226);
                            let _e254 = select((_e231 - _e251), _e251, (_e251 < _e225));
                            let _e259 = textureLoad(global_4, vec3<i32>(_e233.x, _e233.y, 0i).xy, 0i);
                            let _e264 = textureLoad(global_4, vec3<i32>(_e240.x, _e240.y, 0i).xy, 0i);
                            let _e269 = textureLoad(global_4, vec3<i32>(_e247.x, _e247.y, 0i).xy, 0i);
                            let _e274 = textureLoad(global_4, vec3<i32>(_e254.x, _e254.y, 0i).xy, 0i);
                            let _e276 = (_e204 - vec2<f32>(_e223));
                            let _e294 = mix((mix(_e259, _e269, vec4(_e276.x)) + ((_e264 - _e259) * _e276.y)), (mix(_e274, _e264, vec4((1f - _e276.x))) + ((_e269 - _e274) * (1f - _e276.y))), vec4(step(1f, (_e276.x + _e276.y))));
                            let _e295 = vec4((_e219 == 0u));
                            phi_3967_ = select(_e294, _e215, _e295);
                            phi_3969_ = select(_e217, _e294, _e295);
                            phi_3971_ = (_e219 + 1u);
                        }
                    }
                    if !(_e206) {
                        let _e597 = local_7;
                        phi_6623_ = _e597;
                    } else {
                        let _e303 = local_1;
                        let _e305 = local_2;
                        phi_6623_ = mix(_e303, _e305, vec4(fract(f32())));
                    }
                    let _e308 = phi_6623_;
                    phi_6639_ = _e308;
                    break;
                }
            }
            let _e310 = phi_6639_;
            let _e311 = global_3.member[_e70].member_2;
            let _e312 = (_e311 + 1u);
            let _e316 = global_1.member[_e312].member_7;
            let _e320 = global_1.member[_e312].member_8;
            let _e324 = global_1.member[_e312].member_9;
            let _e328 = global_1.member[_e312].member_10;
            let _e329 = global_3.member[_e70].member_2;
            let _e330 = (_e329 + 1u);
            let _e334 = global_2.member[_e330].member;
            let _e338 = global_2.member[_e330].member_1;
            let _e342 = global_2.member[_e330].member_4;
            let _e346 = global_2.member[_e330].member_6;
            switch i32(0u) {
                default: {
                    let _e352 = local_3;
                    let _e353 = (_e352 * vec2<f32>(_e316, _e320));
                    phi_6739_ = _e353;
                    if !(((_e346 & 2u) != 0u)) {
                        phi_6739_ = (round((_e353 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e359 = phi_6739_;
                    phi_6752_ = _e359;
                    if ((_e346 & 32u) != 0u) {
                        phi_6752_ = (_e359 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e364 = phi_6752_;
                    let _e368 = fma(_e364, _e338, ((vec2<f32>(_e324, _e328) * _e334) * vec2<f32>(-0.25f, -0.25f)));
                    let _e370 = ((_e346 & 16u) != 0u);
                    if _e370 {
                        let _e371 = _e342.xy;
                        let _e373 = (_e371 / _e338);
                        let _e376 = textureSampleGrad(global_5, global_7, (_e368 / _e371), (_e75 / _e373), (_e76 / _e373));
                        phi_9540_ = _e376;
                        break;
                    }
                    phi_6868_ = vec4<f32>();
                    phi_6870_ = vec4<f32>();
                    phi_6872_ = 0u;
                    loop {
                        let _e379 = phi_6868_;
                        let _e381 = phi_6870_;
                        let _e383 = phi_6872_;
                        local_4 = _e381;
                        local_5 = _e379;
                        local_8 = _e381;
                        if (_e383 < select(1u, 2u, _e370)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e387 = vec2<i32>(floor(_e368));
                            let _e389 = vec2<i32>(_e342.xy);
                            let _e390 = (vec2<i32>(1i, 1i) * _e389);
                            let _e393 = (((_e387 % _e390) + _e390) % _e390);
                            let _e395 = (_e390 - vec2<i32>(1i, 1i));
                            let _e397 = select((_e395 - _e393), _e393, (_e393 < _e389));
                            let _e401 = ((((_e387 + vec2<i32>(0i, 1i)) % _e390) + _e390) % _e390);
                            let _e404 = select((_e395 - _e401), _e401, (_e401 < _e389));
                            let _e408 = ((((_e387 + vec2<i32>(1i, 0i)) % _e390) + _e390) % _e390);
                            let _e411 = select((_e395 - _e408), _e408, (_e408 < _e389));
                            let _e415 = ((((_e387 + vec2<i32>(1i, 1i)) % _e390) + _e390) % _e390);
                            let _e418 = select((_e395 - _e415), _e415, (_e415 < _e389));
                            let _e423 = textureLoad(global_5, vec3<i32>(_e397.x, _e397.y, 0i).xy, 0i);
                            let _e428 = textureLoad(global_5, vec3<i32>(_e404.x, _e404.y, 0i).xy, 0i);
                            let _e433 = textureLoad(global_5, vec3<i32>(_e411.x, _e411.y, 0i).xy, 0i);
                            let _e438 = textureLoad(global_5, vec3<i32>(_e418.x, _e418.y, 0i).xy, 0i);
                            let _e440 = (_e368 - vec2<f32>(_e387));
                            let _e458 = mix((mix(_e423, _e433, vec4(_e440.x)) + ((_e428 - _e423) * _e440.y)), (mix(_e438, _e428, vec4((1f - _e440.x))) + ((_e433 - _e438) * (1f - _e440.y))), vec4(step(1f, (_e440.x + _e440.y))));
                            let _e459 = vec4((_e383 == 0u));
                            phi_6868_ = select(_e458, _e379, _e459);
                            phi_6870_ = select(_e381, _e458, _e459);
                            phi_6872_ = (_e383 + 1u);
                        }
                    }
                    if !(_e370) {
                        let _e609 = local_8;
                        phi_9524_ = _e609;
                    } else {
                        let _e467 = local_4;
                        let _e469 = local_5;
                        phi_9524_ = mix(_e467, _e469, vec4(fract(f32())));
                    }
                    let _e472 = phi_9524_;
                    phi_9540_ = _e472;
                    break;
                }
            }
            let _e474 = phi_9540_;
            let _e478 = global.member[_e80].member_3;
            let _e480 = _e310.xyz;
            let _e484 = fma((_e474.xyz - _e480), vec3(_e478.w), _e480);
            let _e485 = fma(0f, 0f, 1f);
            let _e487 = fma(2.0078433f, step(_e485, -0.50392157f), _e485);
            let _e489 = fma(-2.0078433f, step(1.5039216f, _e487), _e487);
            let _e492 = fma(2.0078433f, step(_e484.x, -0.50392157f), _e484.x);
            let _e497 = fma(2.0078433f, step(_e484.y, -0.50392157f), _e484.y);
            let _e502 = fma(2.0078433f, step(_e484.z, -0.50392157f), _e484.z);
            let _e508 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e492), _e492), fma(-2.0078433f, step(1.5039216f, _e497), _e497), fma(-2.0078433f, step(1.5039216f, _e502), _e502), _e489).xyz, _e69.xyz, vec3<f32>(0f, 0f, 0f));
            let _e510 = fma(_e489, _e69.w, 0f);
            let _e513 = fma(2.0078433f, step(_e508.x, -0.50392157f), _e508.x);
            let _e519 = fma(2.0078433f, step(_e508.y, -0.50392157f), _e508.y);
            let _e525 = fma(2.0078433f, step(_e508.z, -0.50392157f), _e508.z);
            let _e530 = fma(2.0078433f, step(_e510, -0.50392157f), _e510);
            let _e533 = clamp(fma(-2.0078433f, step(1.5039216f, _e530), _e530), 0f, 1f);
            let _e534 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e513), _e513), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e519), _e519), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e525), _e525), 0f, 1f), _e533);
            let _e539 = vec4<f32>(_e534.x, _e534.y, _e534.z, _e533);
            let _e543 = global_3.member[_e70].member_4;
            phi_11577_ = _e539;
            if (_e543 > 0u) {
                let _e564 = (f32(((_e543 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e539, vec4<f32>((f32(((_e543 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e543 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e543 >> u32(8u)) & 255u)) * 0.003921569f), _e564), vec4(_e564));
            }
            let _e569 = phi_11577_;
            phi_11578_ = _e569;
            let _e615 = local_9;
            phi_11579_ = _e615;
            phi_11580_ = true;
            break;
        }
    }
    let _e571 = phi_11578_;
    let _e573 = phi_11579_;
    let _e575 = phi_11580_;
    if !(_e575) {
        discard;
    }
    global_14 = _e571;
    global_15 = _e573;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_10 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    function_();
    let _e10 = global_14;
    let _e11 = global_15;
    return FragmentOutput(_e10, _e11);
}
