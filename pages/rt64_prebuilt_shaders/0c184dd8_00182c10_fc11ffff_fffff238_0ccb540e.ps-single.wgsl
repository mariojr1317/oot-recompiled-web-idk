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

    let _e66 = global_8;
    let _e67 = global_9;
    let _e68 = global_11;
    switch i32(0u) {
        default: {
            let _e71 = dpdx(_e66.z);
            let _e72 = dpdy(_e66.z);
            let _e73 = dpdx(_e67);
            let _e74 = dpdy(_e67);
            let _e78 = global_3.member[_e68].member;
            if (_e66.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e85 = global_6.member_1[1i];
            let _e87 = max(_e66.z, 0f);
            let _e89 = global_7.member_1;
            let _e90 = (_e89 != 0u);
            let _e94 = global.member[_e78].member_7;
            phi_586_ = false;
            if (_e94 != 0i) {
                phi_586_ = !(_e90);
            }
            let _e98 = phi_586_;
            let _e99 = select(((abs(_e71) + abs(_e72)) * _e85), 0f, _e98);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e90 {
                phi_593_ = (_e87 + _e99);
            } else {
                phi_593_ = (_e87 - _e99);
            }
            let _e103 = phi_593_;
            phi_595_ = _e103;
            phi_598_ = 0u;
            loop {
                let _e105 = phi_595_;
                let _e107 = phi_598_;
                local_5 = _e105;
                if (_e107 < 4u) {
                    let _e113 = (0.0005f / f32((1u << u32((_e107 & 31u)))));
                    let _e115 = local[_e107];
                    if (_e107 < 3u) {
                        let _e119 = local[(_e107 + 1u)];
                        phi_616_ = _e119;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e121 = phi_616_;
                    phi_621_ = false;
                    if _e90 {
                        phi_621_ = ((_e87 + _e113) >= _e115);
                    }
                    let _e125 = phi_621_;
                    if _e125 {
                        phi_596_ = max(_e105, min((_e87 + _e113), bitcast<f32>((bitcast<u32>(_e121) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e90) {
                            phi_630_ = ((_e87 - _e113) < _e121);
                        }
                        let _e130 = phi_630_;
                        phi_636_ = _e105;
                        if _e130 {
                            phi_636_ = min(_e105, max((_e87 - _e113), _e115));
                        }
                        let _e135 = phi_636_;
                        phi_596_ = _e135;
                    }
                    let _e143 = phi_596_;
                    local_3 = _e143;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e414 = local_3;
                    phi_595_ = _e414;
                    phi_598_ = (_e107 + 1u);
                }
            }
            let _e148 = global_3.member[_e68].member_2;
            let _e152 = global_1.member[_e148].member_7;
            let _e156 = global_1.member[_e148].member_8;
            let _e160 = global_1.member[_e148].member_9;
            let _e164 = global_1.member[_e148].member_10;
            let _e165 = global_3.member[_e68].member_2;
            let _e169 = global_2.member[_e165].member;
            let _e173 = global_2.member[_e165].member_1;
            let _e177 = global_2.member[_e165].member_4;
            let _e181 = global_2.member[_e165].member_6;
            switch i32(0u) {
                default: {
                    let _e187 = ((_e67 * 1f) * vec2<f32>(_e152, _e156));
                    phi_3844_ = _e187;
                    if !(((_e181 & 2u) != 0u)) {
                        phi_3844_ = (round((_e187 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e193 = phi_3844_;
                    phi_3850_ = _e193;
                    if ((_e181 & 32u) != 0u) {
                        phi_3850_ = (_e193 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e198 = phi_3850_;
                    let _e202 = fma(_e198, _e173, ((vec2<f32>(_e160, _e164) * _e169) * vec2<f32>(-0.25f, -0.25f)));
                    let _e204 = ((_e181 & 16u) != 0u);
                    if _e204 {
                        let _e205 = _e177.xy;
                        let _e207 = (_e205 / _e173);
                        let _e210 = textureSampleGrad(global_4, global_5, (_e202 / _e205), (_e73 / _e207), (_e74 / _e207));
                        phi_6639_ = _e210;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e213 = phi_3967_;
                        let _e215 = phi_3969_;
                        let _e217 = phi_3971_;
                        local_1 = _e215;
                        local_2 = _e213;
                        local_4 = _e215;
                        if (_e217 < select(1u, 2u, _e204)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e221 = vec2<i32>(floor(_e202));
                            let _e223 = vec2<i32>(_e177.xy);
                            let _e226 = (_e223.x - 1i);
                            let _e230 = (_e223.y - 1i);
                            let _e232 = (_e221 + vec2<i32>(0i, 1i));
                            let _e237 = (_e221 + vec2<i32>(1i, 0i));
                            let _e242 = (_e221 + vec2<i32>(1i, 1i));
                            let _e249 = textureLoad(global_4, vec3<i32>(clamp(_e221.x, 0i, _e226), clamp(_e221.y, 0i, _e230), 0i).xy, 0i);
                            let _e252 = textureLoad(global_4, vec3<i32>(clamp(_e232.x, 0i, _e226), clamp(_e232.y, 0i, _e230), 0i).xy, 0i);
                            let _e255 = textureLoad(global_4, vec3<i32>(clamp(_e237.x, 0i, _e226), clamp(_e237.y, 0i, _e230), 0i).xy, 0i);
                            let _e258 = textureLoad(global_4, vec3<i32>(clamp(_e242.x, 0i, _e226), clamp(_e242.y, 0i, _e230), 0i).xy, 0i);
                            let _e260 = (_e202 - vec2<f32>(_e221));
                            let _e278 = mix((mix(_e249, _e255, vec4(_e260.x)) + ((_e252 - _e249) * _e260.y)), (mix(_e258, _e252, vec4((1f - _e260.x))) + ((_e255 - _e258) * (1f - _e260.y))), vec4(step(1f, (_e260.x + _e260.y))));
                            let _e279 = vec4((_e217 == 0u));
                            phi_3967_ = select(_e278, _e213, _e279);
                            phi_3969_ = select(_e215, _e278, _e279);
                            phi_3971_ = (_e217 + 1u);
                        }
                    }
                    if !(_e204) {
                        let _e430 = local_4;
                        phi_6623_ = _e430;
                    } else {
                        let _e287 = local_1;
                        let _e289 = local_2;
                        phi_6623_ = mix(_e287, _e289, vec4(fract(f32())));
                    }
                    let _e292 = phi_6623_;
                    phi_6638_ = _e292;
                    if ((_e181 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e292.x, _e292.y, _e292.z, select(0f, 1f, ((i32((round((_e292.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e309 = phi_6638_;
                    phi_6639_ = _e309;
                    break;
                }
            }
            let _e311 = phi_6639_;
            let _e315 = global.member[_e78].member;
            let _e318 = fma(_e311.xyz, _e315.xyz, vec3<f32>(0f, 0f, 0f));
            let _e320 = fma(0f, 0f, _e311.w);
            let _e322 = fma(2.0078433f, step(_e320, -0.50392157f), _e320);
            let _e324 = fma(-2.0078433f, step(1.5039216f, _e322), _e322);
            let _e327 = fma(2.0078433f, step(_e318.x, -0.50392157f), _e318.x);
            let _e332 = fma(2.0078433f, step(_e318.y, -0.50392157f), _e318.y);
            let _e337 = fma(2.0078433f, step(_e318.z, -0.50392157f), _e318.z);
            let _e342 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e327), _e327), fma(-2.0078433f, step(1.5039216f, _e332), _e332), fma(-2.0078433f, step(1.5039216f, _e337), _e337), _e324).xyz);
            let _e343 = fma(0f, 0f, _e324);
            let _e346 = fma(2.0078433f, step(_e342.x, -0.50392157f), _e342.x);
            let _e352 = fma(2.0078433f, step(_e342.y, -0.50392157f), _e342.y);
            let _e358 = fma(2.0078433f, step(_e342.z, -0.50392157f), _e342.z);
            let _e363 = fma(2.0078433f, step(_e343, -0.50392157f), _e343);
            let _e366 = clamp(fma(-2.0078433f, step(1.5039216f, _e363), _e363), 0f, 1f);
            let _e367 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e346), _e346), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e352), _e352), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e358), _e358), 0f, 1f), _e366);
            let _e372 = vec4<f32>(_e367.x, _e367.y, _e367.z, _e366);
            let _e376 = global_3.member[_e68].member_4;
            phi_11577_ = _e372;
            if (_e376 > 0u) {
                let _e397 = (f32(((_e376 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e372, vec4<f32>((f32(((_e376 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e376 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e376 >> u32(8u)) & 255u)) * 0.003921569f), _e397), vec4(_e397));
            }
            let _e402 = phi_11577_;
            phi_11578_ = _e402;
            let _e437 = local_5;
            phi_11579_ = _e437;
            phi_11580_ = true;
            break;
        }
    }
    let _e404 = phi_11578_;
    let _e406 = phi_11579_;
    let _e408 = phi_11580_;
    if !(_e408) {
        discard;
    }
    global_12 = _e404;
    global_13 = _e406;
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
