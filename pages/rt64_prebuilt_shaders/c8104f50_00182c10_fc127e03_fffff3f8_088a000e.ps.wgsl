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
@group(1) @binding(8)
var global_5: sampler;
@group(3) @binding(0)
var<uniform> global_6: type_30;
var<immediate> global_7: type_32;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;
var<private> global_13: vec4<f32>;
var<private> global_14: f32 = 0f;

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
    var phi_6638_: vec4<f32>;
    var phi_6639_: vec4<f32>;
    var phi_11572_: vec4<f32>;
    var phi_11573_: vec4<f32>;
    var phi_11574_: vec4<f32>;
    var phi_11575_: f32;
    var phi_11576_: bool;
    var local_3: f32;
    var local_4: vec4<f32>;
    var local_5: f32;

    let _e70 = global_8;
    let _e71 = global_9;
    let _e72 = global_10;
    let _e73 = global_11;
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
            let _e90 = global_6.member_1[1i];
            let _e92 = max(_e70.z, 0f);
            let _e94 = global_7.member_1;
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
                local_5 = _e110;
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
                    local_3 = _e148;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e460 = local_3;
                    phi_595_ = _e460;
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
                    let _e192 = ((_e71 * 1f) * vec2<f32>(_e157, _e161));
                    phi_3844_ = _e192;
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
                        let _e215 = textureSampleGrad(global_4, global_5, (_e207 / _e210), (_e78 / _e212), (_e79 / _e212));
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
                        local_4 = _e220;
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
                        let _e476 = local_4;
                        phi_6623_ = _e476;
                    } else {
                        let _e306 = local_1;
                        let _e308 = local_2;
                        phi_6623_ = mix(_e306, _e308, vec4(fract(f32())));
                    }
                    let _e311 = phi_6623_;
                    phi_6638_ = _e311;
                    if ((_e186 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e311.x, _e311.y, _e311.z, select(0f, 1f, ((i32((round((_e311.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e328 = phi_6638_;
                    phi_6639_ = _e328;
                    break;
                }
            }
            let _e330 = phi_6639_;
            let _e334 = global.member[_e83].member;
            let _e337 = fma(_e330.xyz, _e72.xyz, vec3<f32>(0f, 0f, 0f));
            let _e339 = fma(0f, 0f, _e330.w);
            let _e341 = fma(2.0078433f, step(_e339, -0.50392157f), _e339);
            let _e343 = fma(-2.0078433f, step(1.5039216f, _e341), _e341);
            let _e346 = fma(2.0078433f, step(_e337.x, -0.50392157f), _e337.x);
            let _e351 = fma(2.0078433f, step(_e337.y, -0.50392157f), _e337.y);
            let _e356 = fma(2.0078433f, step(_e337.z, -0.50392157f), _e337.z);
            let _e362 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e346), _e346), fma(-2.0078433f, step(1.5039216f, _e351), _e351), fma(-2.0078433f, step(1.5039216f, _e356), _e356), _e343).xyz, _e334.xyz, vec3<f32>(0f, 0f, 0f));
            let _e363 = fma(0f, 0f, _e343);
            let _e366 = fma(2.0078433f, step(_e362.x, -0.50392157f), _e362.x);
            let _e372 = fma(2.0078433f, step(_e362.y, -0.50392157f), _e362.y);
            let _e378 = fma(2.0078433f, step(_e362.z, -0.50392157f), _e362.z);
            let _e383 = fma(2.0078433f, step(_e363, -0.50392157f), _e363);
            let _e387 = clamp(fma(-2.0078433f, step(1.5039216f, _e383), _e383), 0f, 1f);
            let _e391 = global.member[_e83].member_4;
            let _e402 = ((((_e391.xyz * _e72.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e366), _e366), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e372), _e372), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e378), _e378), 0f, 1f), _e383).xyz * (1f - _e72.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e406 = vec4<f32>(_e402.x, _e402.y, _e402.z, _e387);
            let _e416 = vec4<f32>(_e406.x, _e406.y, _e406.z, 0f);
            let _e420 = global_3.member[_e73].member_4;
            phi_11572_ = _e416;
            if (_e420 > 0u) {
                let _e441 = (f32(((_e420 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e416, vec4<f32>((f32(((_e420 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e420 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e420 >> u32(8u)) & 255u)) * 0.003921569f), _e441), vec4(_e441));
            }
            let _e446 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e387);
            phi_11574_ = _e446;
            let _e484 = local_5;
            phi_11575_ = _e484;
            phi_11576_ = true;
            break;
        }
    }
    let _e448 = phi_11573_;
    let _e450 = phi_11574_;
    let _e452 = phi_11575_;
    let _e454 = phi_11576_;
    if !(_e454) {
        discard;
    }
    global_12 = _e450;
    global_13 = _e448;
    global_14 = _e452;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e11 = global_12;
    let _e12 = global_13;
    let _e13 = global_14;
    return FragmentOutput(_e11, _e12, _e13);
}
