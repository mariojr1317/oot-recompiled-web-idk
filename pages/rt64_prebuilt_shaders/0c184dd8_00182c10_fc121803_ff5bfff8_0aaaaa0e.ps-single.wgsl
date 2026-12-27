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

    let _e67 = global_8;
    let _e68 = global_9;
    let _e69 = global_10;
    let _e70 = global_11;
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
            let _e87 = global_6.member_1[1i];
            let _e89 = max(_e67.z, 0f);
            let _e91 = global_7.member_1;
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
                local_5 = _e107;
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
                    local_3 = _e145;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e437 = local_3;
                    phi_595_ = _e437;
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
                    let _e189 = ((_e68 * 1f) * vec2<f32>(_e154, _e158));
                    phi_3844_ = _e189;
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
                        let _e212 = textureSampleGrad(global_4, global_5, (_e204 / _e207), (_e75 / _e209), (_e76 / _e209));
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
                        local_4 = _e217;
                        if (_e219 < select(1u, 2u, _e206)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e223 = vec2<i32>(floor(_e204));
                            let _e225 = vec2<i32>(_e179.xy);
                            let _e226 = (vec2<i32>(2i, 2i) * _e225);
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
                        let _e453 = local_4;
                        phi_6623_ = _e453;
                    } else {
                        let _e303 = local_1;
                        let _e305 = local_2;
                        phi_6623_ = mix(_e303, _e305, vec4(fract(f32())));
                    }
                    let _e308 = phi_6623_;
                    phi_6638_ = _e308;
                    if ((_e183 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e308.x, _e308.y, _e308.z, select(0f, 1f, ((i32((round((_e308.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e325 = phi_6638_;
                    phi_6639_ = _e325;
                    break;
                }
            }
            let _e327 = phi_6639_;
            let _e331 = global.member[_e80].member;
            let _e336 = global.member[_e80].member_1[0i];
            let _e339 = fma(_e327.xyz, _e69.xyz, vec3<f32>(0f, 0f, 0f));
            let _e342 = fma(_e327.w, _e69.w, 0f);
            let _e344 = fma(2.0078433f, step(_e342, -0.50392157f), _e342);
            let _e346 = fma(-2.0078433f, step(1.5039216f, _e344), _e344);
            let _e349 = fma(2.0078433f, step(_e339.x, -0.50392157f), _e339.x);
            let _e354 = fma(2.0078433f, step(_e339.y, -0.50392157f), _e339.y);
            let _e359 = fma(2.0078433f, step(_e339.z, -0.50392157f), _e339.z);
            let _e365 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e349), _e349), fma(-2.0078433f, step(1.5039216f, _e354), _e354), fma(-2.0078433f, step(1.5039216f, _e359), _e359), _e346).xyz, _e331.xyz, vec3<f32>(0f, 0f, 0f));
            let _e366 = fma(_e327.w, _e336, _e346);
            let _e369 = fma(2.0078433f, step(_e365.x, -0.50392157f), _e365.x);
            let _e375 = fma(2.0078433f, step(_e365.y, -0.50392157f), _e365.y);
            let _e381 = fma(2.0078433f, step(_e365.z, -0.50392157f), _e365.z);
            let _e386 = fma(2.0078433f, step(_e366, -0.50392157f), _e366);
            let _e389 = clamp(fma(-2.0078433f, step(1.5039216f, _e386), _e386), 0f, 1f);
            let _e390 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e369), _e369), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e375), _e375), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e381), _e381), 0f, 1f), _e389);
            let _e395 = vec4<f32>(_e390.x, _e390.y, _e390.z, _e389);
            let _e399 = global_3.member[_e70].member_4;
            phi_11577_ = _e395;
            if (_e399 > 0u) {
                let _e420 = (f32(((_e399 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e395, vec4<f32>((f32(((_e399 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e399 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e399 >> u32(8u)) & 255u)) * 0.003921569f), _e420), vec4(_e420));
            }
            let _e425 = phi_11577_;
            phi_11578_ = _e425;
            let _e460 = local_5;
            phi_11579_ = _e460;
            phi_11580_ = true;
            break;
        }
    }
    let _e427 = phi_11578_;
    let _e429 = phi_11579_;
    let _e431 = phi_11580_;
    if !(_e431) {
        discard;
    }
    global_12 = _e427;
    global_13 = _e429;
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
