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
                    let _e452 = local_3;
                    phi_595_ = _e452;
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
                            let _e231 = (_e228.x - 1i);
                            let _e235 = (_e228.y - 1i);
                            let _e237 = (_e226 + vec2<i32>(0i, 1i));
                            let _e242 = (_e226 + vec2<i32>(1i, 0i));
                            let _e247 = (_e226 + vec2<i32>(1i, 1i));
                            let _e254 = textureLoad(global_4, vec3<i32>(clamp(_e226.x, 0i, _e231), clamp(_e226.y, 0i, _e235), 0i).xy, 0i);
                            let _e257 = textureLoad(global_4, vec3<i32>(clamp(_e237.x, 0i, _e231), clamp(_e237.y, 0i, _e235), 0i).xy, 0i);
                            let _e260 = textureLoad(global_4, vec3<i32>(clamp(_e242.x, 0i, _e231), clamp(_e242.y, 0i, _e235), 0i).xy, 0i);
                            let _e263 = textureLoad(global_4, vec3<i32>(clamp(_e247.x, 0i, _e231), clamp(_e247.y, 0i, _e235), 0i).xy, 0i);
                            let _e265 = (_e207 - vec2<f32>(_e226));
                            let _e283 = mix((mix(_e254, _e260, vec4(_e265.x)) + ((_e257 - _e254) * _e265.y)), (mix(_e263, _e257, vec4((1f - _e265.x))) + ((_e260 - _e263) * (1f - _e265.y))), vec4(step(1f, (_e265.x + _e265.y))));
                            let _e284 = vec4((_e222 == 0u));
                            phi_3967_ = select(_e283, _e218, _e284);
                            phi_3969_ = select(_e220, _e283, _e284);
                            phi_3971_ = (_e222 + 1u);
                        }
                    }
                    if !(_e209) {
                        let _e468 = local_4;
                        phi_6623_ = _e468;
                    } else {
                        let _e292 = local_1;
                        let _e294 = local_2;
                        phi_6623_ = mix(_e292, _e294, vec4(fract(f32())));
                    }
                    let _e297 = phi_6623_;
                    phi_6638_ = _e297;
                    if ((_e186 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e297.x, _e297.y, _e297.z, select(0f, 1f, ((i32((round((_e297.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e314 = phi_6638_;
                    phi_6639_ = _e314;
                    break;
                }
            }
            let _e316 = phi_6639_;
            let _e320 = global.member[_e83].member;
            let _e325 = global.member[_e83].member_1[0i];
            let _e328 = fma(_e316.xyz, _e72.xyz, vec3<f32>(0f, 0f, 0f));
            let _e331 = fma(_e316.w, _e320.w, 0f);
            let _e333 = fma(2.0078433f, step(_e331, -0.50392157f), _e331);
            let _e335 = fma(-2.0078433f, step(1.5039216f, _e333), _e333);
            let _e338 = fma(2.0078433f, step(_e328.x, -0.50392157f), _e328.x);
            let _e343 = fma(2.0078433f, step(_e328.y, -0.50392157f), _e328.y);
            let _e348 = fma(2.0078433f, step(_e328.z, -0.50392157f), _e328.z);
            let _e354 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e338), _e338), fma(-2.0078433f, step(1.5039216f, _e343), _e343), fma(-2.0078433f, step(1.5039216f, _e348), _e348), _e335).xyz, _e320.xyz, vec3<f32>(0f, 0f, 0f));
            let _e355 = fma(_e316.w, _e325, _e335);
            let _e358 = fma(2.0078433f, step(_e354.x, -0.50392157f), _e354.x);
            let _e364 = fma(2.0078433f, step(_e354.y, -0.50392157f), _e354.y);
            let _e370 = fma(2.0078433f, step(_e354.z, -0.50392157f), _e354.z);
            let _e375 = fma(2.0078433f, step(_e355, -0.50392157f), _e355);
            let _e379 = clamp(fma(-2.0078433f, step(1.5039216f, _e375), _e375), 0f, 1f);
            let _e383 = global.member[_e83].member_4;
            let _e394 = ((((_e383.xyz * _e72.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e358), _e358), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e364), _e364), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e370), _e370), 0f, 1f), _e375).xyz * (1f - _e72.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e398 = vec4<f32>(_e394.x, _e394.y, _e394.z, _e379);
            let _e408 = vec4<f32>(_e398.x, _e398.y, _e398.z, 0f);
            let _e412 = global_3.member[_e73].member_4;
            phi_11572_ = _e408;
            if (_e412 > 0u) {
                let _e433 = (f32(((_e412 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e408, vec4<f32>((f32(((_e412 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e412 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e412 >> u32(8u)) & 255u)) * 0.003921569f), _e433), vec4(_e433));
            }
            let _e438 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e379);
            phi_11574_ = _e438;
            let _e476 = local_5;
            phi_11575_ = _e476;
            phi_11576_ = true;
            break;
        }
    }
    let _e440 = phi_11573_;
    let _e442 = phi_11574_;
    let _e444 = phi_11575_;
    let _e446 = phi_11576_;
    if !(_e446) {
        discard;
    }
    global_12 = _e442;
    global_13 = _e440;
    global_14 = _e444;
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
