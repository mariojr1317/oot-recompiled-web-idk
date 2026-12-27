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
    var phi_3967_: vec4<f32>;
    var phi_3969_: vec4<f32>;
    var phi_3971_: u32;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var phi_6623_: vec4<f32>;
    var phi_6638_: vec4<f32>;
    var phi_6639_: vec4<f32>;
    var phi_11577_: vec4<f32>;
    var phi_11578_: vec4<f32>;
    var phi_11579_: f32;
    var phi_11580_: bool;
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
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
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
                    let _e458 = local_3;
                    phi_595_ = _e458;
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
                            let _e229 = (vec2<i32>(2i, 1i) * _e228);
                            let _e232 = (((_e226 % _e229) + _e229) % _e229);
                            let _e234 = (_e229 - vec2<i32>(1i, 1i));
                            let _e240 = (_e228.y - 1i);
                            let _e242 = (_e226 + vec2<i32>(0i, 1i));
                            let _e245 = (((_e242 % _e229) + _e229) % _e229);
                            let _e252 = (_e226 + vec2<i32>(1i, 0i));
                            let _e255 = (((_e252 % _e229) + _e229) % _e229);
                            let _e262 = (_e226 + vec2<i32>(1i, 1i));
                            let _e265 = (((_e262 % _e229) + _e229) % _e229);
                            let _e274 = textureLoad(global_4, vec3<i32>(select((_e234 - _e232), _e232, (_e232 < _e228)).x, clamp(_e226.y, 0i, _e240), 0i).xy, 0i);
                            let _e277 = textureLoad(global_4, vec3<i32>(select((_e234 - _e245), _e245, (_e245 < _e228)).x, clamp(_e242.y, 0i, _e240), 0i).xy, 0i);
                            let _e280 = textureLoad(global_4, vec3<i32>(select((_e234 - _e255), _e255, (_e255 < _e228)).x, clamp(_e252.y, 0i, _e240), 0i).xy, 0i);
                            let _e283 = textureLoad(global_4, vec3<i32>(select((_e234 - _e265), _e265, (_e265 < _e228)).x, clamp(_e262.y, 0i, _e240), 0i).xy, 0i);
                            let _e285 = (_e207 - vec2<f32>(_e226));
                            let _e303 = mix((mix(_e274, _e280, vec4(_e285.x)) + ((_e277 - _e274) * _e285.y)), (mix(_e283, _e277, vec4((1f - _e285.x))) + ((_e280 - _e283) * (1f - _e285.y))), vec4(step(1f, (_e285.x + _e285.y))));
                            let _e304 = vec4((_e222 == 0u));
                            phi_3967_ = select(_e303, _e218, _e304);
                            phi_3969_ = select(_e220, _e303, _e304);
                            phi_3971_ = (_e222 + 1u);
                        }
                    }
                    if !(_e209) {
                        let _e474 = local_4;
                        phi_6623_ = _e474;
                    } else {
                        let _e312 = local_1;
                        let _e314 = local_2;
                        phi_6623_ = mix(_e312, _e314, vec4(fract(f32())));
                    }
                    let _e317 = phi_6623_;
                    phi_6638_ = _e317;
                    if ((_e186 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e317.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e334 = phi_6638_;
                    phi_6639_ = _e334;
                    break;
                }
            }
            let _e336 = phi_6639_;
            let _e340 = global.member[_e83].member;
            let _e342 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e340.xyz);
            let _e345 = fma(_e336.w, _e340.w, 0f);
            let _e347 = fma(2.0078433f, step(_e345, -0.50392157f), _e345);
            let _e349 = fma(-2.0078433f, step(1.5039216f, _e347), _e347);
            let _e352 = fma(2.0078433f, step(_e342.x, -0.50392157f), _e342.x);
            let _e357 = fma(2.0078433f, step(_e342.y, -0.50392157f), _e342.y);
            let _e362 = fma(2.0078433f, step(_e342.z, -0.50392157f), _e342.z);
            let _e367 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e352), _e352), fma(-2.0078433f, step(1.5039216f, _e357), _e357), fma(-2.0078433f, step(1.5039216f, _e362), _e362), _e349).xyz);
            let _e368 = fma(0f, 0f, _e349);
            let _e371 = fma(2.0078433f, step(_e367.x, -0.50392157f), _e367.x);
            let _e377 = fma(2.0078433f, step(_e367.y, -0.50392157f), _e367.y);
            let _e383 = fma(2.0078433f, step(_e367.z, -0.50392157f), _e367.z);
            let _e388 = fma(2.0078433f, step(_e368, -0.50392157f), _e368);
            let _e392 = clamp(fma(-2.0078433f, step(1.5039216f, _e388), _e388), 0f, 1f);
            let _e396 = global.member[_e83].member_4;
            let _e407 = ((((_e396.xyz * _e72.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e371), _e371), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e377), _e377), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e383), _e383), 0f, 1f), _e388).xyz * (1f - _e72.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e411 = vec4<f32>(_e407.x, _e407.y, _e407.z, _e392);
            let _e416 = vec4<f32>(_e411.x, _e411.y, _e411.z, _e392);
            let _e420 = global_3.member[_e73].member_4;
            phi_11577_ = _e416;
            if (_e420 > 0u) {
                let _e441 = (f32(((_e420 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e416, vec4<f32>((f32(((_e420 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e420 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e420 >> u32(8u)) & 255u)) * 0.003921569f), _e441), vec4(_e441));
            }
            let _e446 = phi_11577_;
            phi_11578_ = _e446;
            let _e481 = local_5;
            phi_11579_ = _e481;
            phi_11580_ = true;
            break;
        }
    }
    let _e448 = phi_11578_;
    let _e450 = phi_11579_;
    let _e452 = phi_11580_;
    if !(_e452) {
        discard;
    }
    global_12 = _e448;
    global_13 = _e450;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e10 = global_12;
    let _e11 = global_13;
    return FragmentOutput(_e10, _e11);
}
