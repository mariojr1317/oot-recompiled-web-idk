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
var<private> global_15: vec4<f32>;
var<private> global_16: f32 = 0f;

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
    var phi_11572_: vec4<f32>;
    var phi_11573_: vec4<f32>;
    var phi_11574_: vec4<f32>;
    var phi_11575_: f32;
    var phi_11576_: bool;
    var local_6: f32;
    var local_7: vec4<f32>;
    var local_8: vec4<f32>;
    var local_9: f32;

    let _e70 = global_10;
    let _e71 = global_11;
    let _e72 = global_12;
    let _e73 = global_13;
    switch i32(0u) {
        default: {
            let _e76 = dpdx(_e70.z);
            let _e77 = dpdy(_e70.z);
            let _e78 = dpdx(_e71);
            let _e79 = dpdy(_e71);
            let _e83 = global_3.member[_e73].member;
            if (_e70.z > 0.9980469f) {
                phi_11573_ = vec4<f32>();
                phi_11574_ = vec4<f32>();
                phi_11575_ = 0f;
                phi_11576_ = false;
                break;
            }
            let _e90 = global_8.member_1[1i];
            let _e92 = max(_e70.z, 0f);
            let _e94 = global_9.member_1;
            let _e95 = (_e94 != 0u);
            let _e99 = global.member[_e83].member_7;
            phi_586_ = false;
            if (_e99 != 0i) {
                phi_586_ = !(_e95);
            }
            let _e103 = phi_586_;
            let _e104 = select(((abs(_e76) + abs(_e77)) * _e90), 0f, _e103);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e95 {
                phi_593_ = (_e92 + _e104);
            } else {
                phi_593_ = (_e92 - _e104);
            }
            let _e108 = phi_593_;
            phi_595_ = _e108;
            phi_598_ = 0u;
            loop {
                let _e110 = phi_595_;
                let _e112 = phi_598_;
                local_9 = _e110;
                if (_e112 < 4u) {
                    let _e118 = (0.0005f / f32((1u << u32((_e112 & 31u)))));
                    let _e120 = local[_e112];
                    if (_e112 < 3u) {
                        let _e124 = local[(_e112 + 1u)];
                        phi_616_ = _e124;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e126 = phi_616_;
                    phi_621_ = false;
                    if _e95 {
                        phi_621_ = ((_e92 + _e118) >= _e120);
                    }
                    let _e130 = phi_621_;
                    if _e130 {
                        phi_596_ = max(_e110, min((_e92 + _e118), bitcast<f32>((bitcast<u32>(_e126) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e95) {
                            phi_630_ = ((_e92 - _e118) < _e126);
                        }
                        let _e135 = phi_630_;
                        phi_636_ = _e110;
                        if _e135 {
                            phi_636_ = min(_e110, max((_e92 - _e118), _e120));
                        }
                        let _e140 = phi_636_;
                        phi_596_ = _e140;
                    }
                    let _e148 = phi_596_;
                    local_6 = _e148;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e591 = local_6;
                    phi_595_ = _e591;
                    phi_598_ = (_e112 + 1u);
                }
            }
            let _e153 = global_3.member[_e73].member_2;
            let _e157 = global_1.member[_e153].member_7;
            let _e161 = global_1.member[_e153].member_8;
            let _e165 = global_1.member[_e153].member_9;
            let _e169 = global_1.member[_e153].member_10;
            let _e170 = global_3.member[_e73].member_2;
            let _e174 = global_2.member[_e170].member;
            let _e178 = global_2.member[_e170].member_1;
            let _e182 = global_2.member[_e170].member_4;
            let _e186 = global_2.member[_e170].member_6;
            switch i32(0u) {
                default: {
                    let _e190 = (_e71 * 1f);
                    let _e192 = (_e190 * vec2<f32>(_e157, _e161));
                    phi_3844_ = _e192;
                    local_3 = _e190;
                    if !(((_e186 & 2u) != 0u)) {
                        phi_3844_ = (round((_e192 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e198 = phi_3844_;
                    phi_3850_ = _e198;
                    if ((_e186 & 32u) != 0u) {
                        phi_3850_ = (_e198 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e203 = phi_3850_;
                    let _e207 = fma(_e203, _e178, ((vec2<f32>(_e165, _e169) * _e174) * vec2<f32>(-0.25f, -0.25f)));
                    let _e209 = ((_e186 & 16u) != 0u);
                    if _e209 {
                        let _e210 = _e182.xy;
                        let _e212 = (_e210 / _e178);
                        let _e215 = textureSampleGrad(global_4, global_6, (_e207 / _e210), (_e78 / _e212), (_e79 / _e212));
                        phi_6639_ = _e215;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e218 = phi_3967_;
                        let _e220 = phi_3969_;
                        let _e222 = phi_3971_;
                        local_1 = _e220;
                        local_2 = _e218;
                        local_7 = _e220;
                        if (_e222 < select(1u, 2u, _e209)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e226 = vec2<i32>(floor(_e207));
                            let _e228 = vec2<i32>(_e182.xy);
                            let _e229 = (vec2<i32>(1i, 1i) * _e228);
                            let _e232 = (((_e226 % _e229) + _e229) % _e229);
                            let _e234 = (_e229 - vec2<i32>(1i, 1i));
                            let _e236 = select((_e234 - _e232), _e232, (_e232 < _e228));
                            let _e240 = ((((_e226 + vec2<i32>(0i, 1i)) % _e229) + _e229) % _e229);
                            let _e243 = select((_e234 - _e240), _e240, (_e240 < _e228));
                            let _e247 = ((((_e226 + vec2<i32>(1i, 0i)) % _e229) + _e229) % _e229);
                            let _e250 = select((_e234 - _e247), _e247, (_e247 < _e228));
                            let _e254 = ((((_e226 + vec2<i32>(1i, 1i)) % _e229) + _e229) % _e229);
                            let _e257 = select((_e234 - _e254), _e254, (_e254 < _e228));
                            let _e262 = textureLoad(global_4, vec3<i32>(_e236.x, _e236.y, 0i).xy, 0i);
                            let _e267 = textureLoad(global_4, vec3<i32>(_e243.x, _e243.y, 0i).xy, 0i);
                            let _e272 = textureLoad(global_4, vec3<i32>(_e250.x, _e250.y, 0i).xy, 0i);
                            let _e277 = textureLoad(global_4, vec3<i32>(_e257.x, _e257.y, 0i).xy, 0i);
                            let _e279 = (_e207 - vec2<f32>(_e226));
                            let _e297 = mix((mix(_e262, _e272, vec4(_e279.x)) + ((_e267 - _e262) * _e279.y)), (mix(_e277, _e267, vec4((1f - _e279.x))) + ((_e272 - _e277) * (1f - _e279.y))), vec4(step(1f, (_e279.x + _e279.y))));
                            let _e298 = vec4((_e222 == 0u));
                            phi_3967_ = select(_e297, _e218, _e298);
                            phi_3969_ = select(_e220, _e297, _e298);
                            phi_3971_ = (_e222 + 1u);
                        }
                    }
                    if !(_e209) {
                        let _e607 = local_7;
                        phi_6623_ = _e607;
                    } else {
                        let _e306 = local_1;
                        let _e308 = local_2;
                        phi_6623_ = mix(_e306, _e308, vec4(fract(f32())));
                    }
                    let _e311 = phi_6623_;
                    phi_6639_ = _e311;
                    break;
                }
            }
            let _e313 = phi_6639_;
            let _e314 = global_3.member[_e73].member_2;
            let _e315 = (_e314 + 1u);
            let _e319 = global_1.member[_e315].member_7;
            let _e323 = global_1.member[_e315].member_8;
            let _e327 = global_1.member[_e315].member_9;
            let _e331 = global_1.member[_e315].member_10;
            let _e332 = global_3.member[_e73].member_2;
            let _e333 = (_e332 + 1u);
            let _e337 = global_2.member[_e333].member;
            let _e341 = global_2.member[_e333].member_1;
            let _e345 = global_2.member[_e333].member_4;
            let _e349 = global_2.member[_e333].member_6;
            switch i32(0u) {
                default: {
                    let _e355 = local_3;
                    let _e356 = (_e355 * vec2<f32>(_e319, _e323));
                    phi_6739_ = _e356;
                    if !(((_e349 & 2u) != 0u)) {
                        phi_6739_ = (round((_e356 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e362 = phi_6739_;
                    phi_6752_ = _e362;
                    if ((_e349 & 32u) != 0u) {
                        phi_6752_ = (_e362 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e367 = phi_6752_;
                    let _e371 = fma(_e367, _e341, ((vec2<f32>(_e327, _e331) * _e337) * vec2<f32>(-0.25f, -0.25f)));
                    let _e373 = ((_e349 & 16u) != 0u);
                    if _e373 {
                        let _e374 = _e345.xy;
                        let _e376 = (_e374 / _e341);
                        let _e379 = textureSampleGrad(global_5, global_7, (_e371 / _e374), (_e78 / _e376), (_e79 / _e376));
                        phi_9540_ = _e379;
                        break;
                    }
                    phi_6868_ = vec4<f32>();
                    phi_6870_ = vec4<f32>();
                    phi_6872_ = 0u;
                    loop {
                        let _e382 = phi_6868_;
                        let _e384 = phi_6870_;
                        let _e386 = phi_6872_;
                        local_4 = _e384;
                        local_5 = _e382;
                        local_8 = _e384;
                        if (_e386 < select(1u, 2u, _e373)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e390 = vec2<i32>(floor(_e371));
                            let _e392 = vec2<i32>(_e345.xy);
                            let _e393 = (vec2<i32>(1i, 1i) * _e392);
                            let _e396 = (((_e390 % _e393) + _e393) % _e393);
                            let _e398 = (_e393 - vec2<i32>(1i, 1i));
                            let _e400 = select((_e398 - _e396), _e396, (_e396 < _e392));
                            let _e404 = ((((_e390 + vec2<i32>(0i, 1i)) % _e393) + _e393) % _e393);
                            let _e407 = select((_e398 - _e404), _e404, (_e404 < _e392));
                            let _e411 = ((((_e390 + vec2<i32>(1i, 0i)) % _e393) + _e393) % _e393);
                            let _e414 = select((_e398 - _e411), _e411, (_e411 < _e392));
                            let _e418 = ((((_e390 + vec2<i32>(1i, 1i)) % _e393) + _e393) % _e393);
                            let _e421 = select((_e398 - _e418), _e418, (_e418 < _e392));
                            let _e426 = textureLoad(global_5, vec3<i32>(_e400.x, _e400.y, 0i).xy, 0i);
                            let _e431 = textureLoad(global_5, vec3<i32>(_e407.x, _e407.y, 0i).xy, 0i);
                            let _e436 = textureLoad(global_5, vec3<i32>(_e414.x, _e414.y, 0i).xy, 0i);
                            let _e441 = textureLoad(global_5, vec3<i32>(_e421.x, _e421.y, 0i).xy, 0i);
                            let _e443 = (_e371 - vec2<f32>(_e390));
                            let _e461 = mix((mix(_e426, _e436, vec4(_e443.x)) + ((_e431 - _e426) * _e443.y)), (mix(_e441, _e431, vec4((1f - _e443.x))) + ((_e436 - _e441) * (1f - _e443.y))), vec4(step(1f, (_e443.x + _e443.y))));
                            let _e462 = vec4((_e386 == 0u));
                            phi_6868_ = select(_e461, _e382, _e462);
                            phi_6870_ = select(_e384, _e461, _e462);
                            phi_6872_ = (_e386 + 1u);
                        }
                    }
                    if !(_e373) {
                        let _e619 = local_8;
                        phi_9524_ = _e619;
                    } else {
                        let _e470 = local_4;
                        let _e472 = local_5;
                        phi_9524_ = mix(_e470, _e472, vec4(fract(f32())));
                    }
                    let _e475 = phi_9524_;
                    phi_9540_ = _e475;
                    break;
                }
            }
            let _e477 = phi_9540_;
            let _e481 = global.member[_e83].member_3;
            let _e483 = _e313.xyz;
            let _e487 = fma((_e477.xyz - _e483), vec3(_e481.w), _e483);
            let _e488 = fma(0f, 0f, 1f);
            let _e490 = fma(2.0078433f, step(_e488, -0.50392157f), _e488);
            let _e492 = fma(-2.0078433f, step(1.5039216f, _e490), _e490);
            let _e495 = fma(2.0078433f, step(_e487.x, -0.50392157f), _e487.x);
            let _e500 = fma(2.0078433f, step(_e487.y, -0.50392157f), _e487.y);
            let _e505 = fma(2.0078433f, step(_e487.z, -0.50392157f), _e487.z);
            let _e511 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e495), _e495), fma(-2.0078433f, step(1.5039216f, _e500), _e500), fma(-2.0078433f, step(1.5039216f, _e505), _e505), _e492).xyz, _e72.xyz, vec3<f32>(0f, 0f, 0f));
            let _e513 = fma(_e492, _e72.w, 0f);
            let _e516 = fma(2.0078433f, step(_e511.x, -0.50392157f), _e511.x);
            let _e522 = fma(2.0078433f, step(_e511.y, -0.50392157f), _e511.y);
            let _e528 = fma(2.0078433f, step(_e511.z, -0.50392157f), _e511.z);
            let _e533 = fma(2.0078433f, step(_e513, -0.50392157f), _e513);
            let _e536 = clamp(fma(-2.0078433f, step(1.5039216f, _e533), _e533), 0f, 1f);
            let _e537 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e516), _e516), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e522), _e522), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e528), _e528), 0f, 1f), _e536);
            let _e547 = vec4<f32>(_e537.x, _e537.y, _e537.z, 0.03137255f);
            let _e551 = global_3.member[_e73].member_4;
            phi_11572_ = _e547;
            if (_e551 > 0u) {
                let _e572 = (f32(((_e551 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e547, vec4<f32>((f32(((_e551 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e551 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e551 >> u32(8u)) & 255u)) * 0.003921569f), _e572), vec4(_e572));
            }
            let _e577 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e536);
            phi_11574_ = _e577;
            let _e626 = local_9;
            phi_11575_ = _e626;
            phi_11576_ = true;
            break;
        }
    }
    let _e579 = phi_11573_;
    let _e581 = phi_11574_;
    let _e583 = phi_11575_;
    let _e585 = phi_11576_;
    if !(_e585) {
        discard;
    }
    global_14 = _e581;
    global_15 = _e579;
    global_16 = _e583;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_10 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    function_();
    let _e11 = global_14;
    let _e12 = global_15;
    let _e13 = global_16;
    return FragmentOutput(_e11, _e12, _e13);
}
