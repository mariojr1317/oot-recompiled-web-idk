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

    let _e72 = global_8;
    let _e73 = global_9;
    let _e74 = global_10;
    let _e75 = global_11;
    switch i32(0u) {
        default: {
            let _e78 = dpdx(_e72.z);
            let _e79 = dpdy(_e72.z);
            let _e80 = dpdx(_e73);
            let _e81 = dpdy(_e73);
            let _e85 = global_3.member[_e75].member;
            if (_e72.z > 0.9980469f) {
                phi_11573_ = vec4<f32>();
                phi_11574_ = vec4<f32>();
                phi_11575_ = 0f;
                phi_11576_ = false;
                break;
            }
            let _e92 = global_6.member_1[1i];
            let _e94 = max(_e72.z, 0f);
            let _e96 = global_7.member_1;
            let _e97 = (_e96 != 0u);
            let _e101 = global.member[_e85].member_7;
            phi_586_ = false;
            if (_e101 != 0i) {
                phi_586_ = !(_e97);
            }
            let _e105 = phi_586_;
            let _e106 = select(((abs(_e78) + abs(_e79)) * _e92), 0f, _e105);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e97 {
                phi_593_ = (_e94 + _e106);
            } else {
                phi_593_ = (_e94 - _e106);
            }
            let _e110 = phi_593_;
            phi_595_ = _e110;
            phi_598_ = 0u;
            loop {
                let _e112 = phi_595_;
                let _e114 = phi_598_;
                local_5 = _e112;
                if (_e114 < 4u) {
                    let _e120 = (0.0005f / f32((1u << u32((_e114 & 31u)))));
                    let _e122 = local[_e114];
                    if (_e114 < 3u) {
                        let _e126 = local[(_e114 + 1u)];
                        phi_616_ = _e126;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e128 = phi_616_;
                    phi_621_ = false;
                    if _e97 {
                        phi_621_ = ((_e94 + _e120) >= _e122);
                    }
                    let _e132 = phi_621_;
                    if _e132 {
                        phi_596_ = max(_e112, min((_e94 + _e120), bitcast<f32>((bitcast<u32>(_e128) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e97) {
                            phi_630_ = ((_e94 - _e120) < _e128);
                        }
                        let _e137 = phi_630_;
                        phi_636_ = _e112;
                        if _e137 {
                            phi_636_ = min(_e112, max((_e94 - _e120), _e122));
                        }
                        let _e142 = phi_636_;
                        phi_596_ = _e142;
                    }
                    let _e150 = phi_596_;
                    local_3 = _e150;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e474 = local_3;
                    phi_595_ = _e474;
                    phi_598_ = (_e114 + 1u);
                }
            }
            let _e155 = global_3.member[_e75].member_2;
            let _e159 = global_1.member[_e155].member_7;
            let _e163 = global_1.member[_e155].member_8;
            let _e167 = global_1.member[_e155].member_9;
            let _e171 = global_1.member[_e155].member_10;
            let _e172 = global_3.member[_e75].member_2;
            let _e176 = global_2.member[_e172].member;
            let _e180 = global_2.member[_e172].member_1;
            let _e184 = global_2.member[_e172].member_4;
            let _e188 = global_2.member[_e172].member_6;
            switch i32(0u) {
                default: {
                    let _e194 = ((_e73 * 1f) * vec2<f32>(_e159, _e163));
                    phi_3844_ = _e194;
                    if !(((_e188 & 2u) != 0u)) {
                        phi_3844_ = (round((_e194 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e200 = phi_3844_;
                    phi_3850_ = _e200;
                    if ((_e188 & 32u) != 0u) {
                        phi_3850_ = (_e200 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e205 = phi_3850_;
                    let _e209 = fma(_e205, _e180, ((vec2<f32>(_e167, _e171) * _e176) * vec2<f32>(-0.25f, -0.25f)));
                    let _e211 = ((_e188 & 16u) != 0u);
                    if _e211 {
                        let _e212 = _e184.xy;
                        let _e214 = (_e212 / _e180);
                        let _e217 = textureSampleGrad(global_4, global_5, (_e209 / _e212), (_e80 / _e214), (_e81 / _e214));
                        phi_6639_ = _e217;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e220 = phi_3967_;
                        let _e222 = phi_3969_;
                        let _e224 = phi_3971_;
                        local_1 = _e222;
                        local_2 = _e220;
                        local_4 = _e222;
                        if (_e224 < select(1u, 2u, _e211)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e228 = vec2<i32>(floor(_e209));
                            let _e230 = vec2<i32>(_e184.xy);
                            let _e231 = (vec2<i32>(2i, 1i) * _e230);
                            let _e234 = (((_e228 % _e231) + _e231) % _e231);
                            let _e236 = (_e231 - vec2<i32>(1i, 1i));
                            let _e242 = (_e230.y - 1i);
                            let _e244 = (_e228 + vec2<i32>(0i, 1i));
                            let _e247 = (((_e244 % _e231) + _e231) % _e231);
                            let _e254 = (_e228 + vec2<i32>(1i, 0i));
                            let _e257 = (((_e254 % _e231) + _e231) % _e231);
                            let _e264 = (_e228 + vec2<i32>(1i, 1i));
                            let _e267 = (((_e264 % _e231) + _e231) % _e231);
                            let _e276 = textureLoad(global_4, vec3<i32>(select((_e236 - _e234), _e234, (_e234 < _e230)).x, clamp(_e228.y, 0i, _e242), 0i).xy, 0i);
                            let _e279 = textureLoad(global_4, vec3<i32>(select((_e236 - _e247), _e247, (_e247 < _e230)).x, clamp(_e244.y, 0i, _e242), 0i).xy, 0i);
                            let _e282 = textureLoad(global_4, vec3<i32>(select((_e236 - _e257), _e257, (_e257 < _e230)).x, clamp(_e254.y, 0i, _e242), 0i).xy, 0i);
                            let _e285 = textureLoad(global_4, vec3<i32>(select((_e236 - _e267), _e267, (_e267 < _e230)).x, clamp(_e264.y, 0i, _e242), 0i).xy, 0i);
                            let _e287 = (_e209 - vec2<f32>(_e228));
                            let _e305 = mix((mix(_e276, _e282, vec4(_e287.x)) + ((_e279 - _e276) * _e287.y)), (mix(_e285, _e279, vec4((1f - _e287.x))) + ((_e282 - _e285) * (1f - _e287.y))), vec4(step(1f, (_e287.x + _e287.y))));
                            let _e306 = vec4((_e224 == 0u));
                            phi_3967_ = select(_e305, _e220, _e306);
                            phi_3969_ = select(_e222, _e305, _e306);
                            phi_3971_ = (_e224 + 1u);
                        }
                    }
                    if !(_e211) {
                        let _e490 = local_4;
                        phi_6623_ = _e490;
                    } else {
                        let _e314 = local_1;
                        let _e316 = local_2;
                        phi_6623_ = mix(_e314, _e316, vec4(fract(f32())));
                    }
                    let _e319 = phi_6623_;
                    phi_6638_ = _e319;
                    if ((_e188 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e319.x, _e319.y, _e319.z, select(0f, 1f, ((i32((round((_e319.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e336 = phi_6638_;
                    phi_6639_ = _e336;
                    break;
                }
            }
            let _e338 = phi_6639_;
            let _e342 = global.member[_e85].member;
            let _e347 = global.member[_e85].member_1[0i];
            let _e350 = fma(_e338.xyz, _e74.xyz, vec3<f32>(0f, 0f, 0f));
            let _e353 = fma(_e338.w, _e342.w, 0f);
            let _e355 = fma(2.0078433f, step(_e353, -0.50392157f), _e353);
            let _e357 = fma(-2.0078433f, step(1.5039216f, _e355), _e355);
            let _e360 = fma(2.0078433f, step(_e350.x, -0.50392157f), _e350.x);
            let _e365 = fma(2.0078433f, step(_e350.y, -0.50392157f), _e350.y);
            let _e370 = fma(2.0078433f, step(_e350.z, -0.50392157f), _e350.z);
            let _e376 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e360), _e360), fma(-2.0078433f, step(1.5039216f, _e365), _e365), fma(-2.0078433f, step(1.5039216f, _e370), _e370), _e357).xyz, _e342.xyz, vec3<f32>(0f, 0f, 0f));
            let _e377 = fma(_e338.w, _e347, _e357);
            let _e380 = fma(2.0078433f, step(_e376.x, -0.50392157f), _e376.x);
            let _e386 = fma(2.0078433f, step(_e376.y, -0.50392157f), _e376.y);
            let _e392 = fma(2.0078433f, step(_e376.z, -0.50392157f), _e376.z);
            let _e397 = fma(2.0078433f, step(_e377, -0.50392157f), _e377);
            let _e401 = clamp(fma(-2.0078433f, step(1.5039216f, _e397), _e397), 0f, 1f);
            let _e405 = global.member[_e85].member_4;
            let _e416 = ((((_e405.xyz * _e74.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e380), _e380), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e386), _e386), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e392), _e392), 0f, 1f), _e397).xyz * (1f - _e74.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e420 = vec4<f32>(_e416.x, _e416.y, _e416.z, _e401);
            let _e430 = vec4<f32>(_e420.x, _e420.y, _e420.z, 0.03137255f);
            let _e434 = global_3.member[_e75].member_4;
            phi_11572_ = _e430;
            if (_e434 > 0u) {
                let _e455 = (f32(((_e434 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11572_ = mix(_e430, vec4<f32>((f32(((_e434 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e434 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e434 >> u32(8u)) & 255u)) * 0.003921569f), _e455), vec4(_e455));
            }
            let _e460 = phi_11572_;
            phi_11573_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e401);
            phi_11574_ = _e460;
            let _e498 = local_5;
            phi_11575_ = _e498;
            phi_11576_ = true;
            break;
        }
    }
    let _e462 = phi_11573_;
    let _e464 = phi_11574_;
    let _e466 = phi_11575_;
    let _e468 = phi_11576_;
    if !(_e468) {
        discard;
    }
    global_12 = _e464;
    global_13 = _e462;
    global_14 = _e466;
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
