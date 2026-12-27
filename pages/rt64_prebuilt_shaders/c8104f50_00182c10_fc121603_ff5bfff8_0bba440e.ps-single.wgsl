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

    let _e68 = global_8;
    let _e69 = global_9;
    let _e70 = global_10;
    let _e71 = global_11;
    switch i32(0u) {
        default: {
            let _e74 = dpdx(_e68.z);
            let _e75 = dpdy(_e68.z);
            let _e76 = dpdx(_e69);
            let _e77 = dpdy(_e69);
            let _e81 = global_3.member[_e71].member;
            if (_e68.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e88 = global_6.member_1[1i];
            let _e90 = max(_e68.z, 0f);
            let _e92 = global_7.member_1;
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
                local_5 = _e108;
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
                    local_3 = _e146;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e463 = local_3;
                    phi_595_ = _e463;
                    phi_598_ = (_e110 + 1u);
                }
            }
            let _e151 = global_3.member[_e71].member_2;
            let _e155 = global_1.member[_e151].member_7;
            let _e159 = global_1.member[_e151].member_8;
            let _e163 = global_1.member[_e151].member_9;
            let _e167 = global_1.member[_e151].member_10;
            let _e168 = global_3.member[_e71].member_2;
            let _e172 = global_2.member[_e168].member;
            let _e176 = global_2.member[_e168].member_1;
            let _e180 = global_2.member[_e168].member_4;
            let _e184 = global_2.member[_e168].member_6;
            switch i32(0u) {
                default: {
                    let _e190 = ((_e69 * 1f) * vec2<f32>(_e155, _e159));
                    phi_3844_ = _e190;
                    if !(((_e184 & 2u) != 0u)) {
                        phi_3844_ = (round((_e190 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e196 = phi_3844_;
                    phi_3850_ = _e196;
                    if ((_e184 & 32u) != 0u) {
                        phi_3850_ = (_e196 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e201 = phi_3850_;
                    let _e205 = fma(_e201, _e176, ((vec2<f32>(_e163, _e167) * _e172) * vec2<f32>(-0.25f, -0.25f)));
                    let _e207 = ((_e184 & 16u) != 0u);
                    if _e207 {
                        let _e208 = _e180.xy;
                        let _e210 = (_e208 / _e176);
                        let _e213 = textureSampleGrad(global_4, global_5, (_e205 / _e208), (_e76 / _e210), (_e77 / _e210));
                        phi_6639_ = _e213;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e216 = phi_3967_;
                        let _e218 = phi_3969_;
                        let _e220 = phi_3971_;
                        local_1 = _e218;
                        local_2 = _e216;
                        local_4 = _e218;
                        if (_e220 < select(1u, 2u, _e207)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e224 = vec2<i32>(floor(_e205));
                            let _e226 = vec2<i32>(_e180.xy);
                            let _e227 = (vec2<i32>(1i, 1i) * _e226);
                            let _e230 = (((_e224 % _e227) + _e227) % _e227);
                            let _e232 = (_e227 - vec2<i32>(1i, 1i));
                            let _e237 = (_e226.x - 1i);
                            let _e240 = (_e224 + vec2<i32>(0i, 1i));
                            let _e243 = (((_e240 % _e227) + _e227) % _e227);
                            let _e250 = (_e224 + vec2<i32>(1i, 0i));
                            let _e253 = (((_e250 % _e227) + _e227) % _e227);
                            let _e260 = (_e224 + vec2<i32>(1i, 1i));
                            let _e263 = (((_e260 % _e227) + _e227) % _e227);
                            let _e272 = textureLoad(global_4, vec3<i32>(clamp(_e224.x, 0i, _e237), select((_e232 - _e230), _e230, (_e230 < _e226)).y, 0i).xy, 0i);
                            let _e275 = textureLoad(global_4, vec3<i32>(clamp(_e240.x, 0i, _e237), select((_e232 - _e243), _e243, (_e243 < _e226)).y, 0i).xy, 0i);
                            let _e278 = textureLoad(global_4, vec3<i32>(clamp(_e250.x, 0i, _e237), select((_e232 - _e253), _e253, (_e253 < _e226)).y, 0i).xy, 0i);
                            let _e281 = textureLoad(global_4, vec3<i32>(clamp(_e260.x, 0i, _e237), select((_e232 - _e263), _e263, (_e263 < _e226)).y, 0i).xy, 0i);
                            let _e283 = (_e205 - vec2<f32>(_e224));
                            let _e301 = mix((mix(_e272, _e278, vec4(_e283.x)) + ((_e275 - _e272) * _e283.y)), (mix(_e281, _e275, vec4((1f - _e283.x))) + ((_e278 - _e281) * (1f - _e283.y))), vec4(step(1f, (_e283.x + _e283.y))));
                            let _e302 = vec4((_e220 == 0u));
                            phi_3967_ = select(_e301, _e216, _e302);
                            phi_3969_ = select(_e218, _e301, _e302);
                            phi_3971_ = (_e220 + 1u);
                        }
                    }
                    if !(_e207) {
                        let _e479 = local_4;
                        phi_6623_ = _e479;
                    } else {
                        let _e310 = local_1;
                        let _e312 = local_2;
                        phi_6623_ = mix(_e310, _e312, vec4(fract(f32())));
                    }
                    let _e315 = phi_6623_;
                    phi_6638_ = _e315;
                    if ((_e184 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e315.x, _e315.y, _e315.z, select(0f, 1f, ((i32((round((_e315.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e332 = phi_6638_;
                    phi_6639_ = _e332;
                    break;
                }
            }
            let _e334 = phi_6639_;
            let _e338 = global.member[_e81].member;
            let _e343 = global.member[_e81].member_1[0i];
            let _e346 = fma(_e334.xyz, _e70.xyz, vec3<f32>(0f, 0f, 0f));
            let _e349 = fma(_e334.w, _e338.w, 0f);
            let _e351 = fma(2.0078433f, step(_e349, -0.50392157f), _e349);
            let _e353 = fma(-2.0078433f, step(1.5039216f, _e351), _e351);
            let _e356 = fma(2.0078433f, step(_e346.x, -0.50392157f), _e346.x);
            let _e361 = fma(2.0078433f, step(_e346.y, -0.50392157f), _e346.y);
            let _e366 = fma(2.0078433f, step(_e346.z, -0.50392157f), _e346.z);
            let _e372 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e356), _e356), fma(-2.0078433f, step(1.5039216f, _e361), _e361), fma(-2.0078433f, step(1.5039216f, _e366), _e366), _e353).xyz, _e338.xyz, vec3<f32>(0f, 0f, 0f));
            let _e373 = fma(_e334.w, _e343, _e353);
            let _e376 = fma(2.0078433f, step(_e372.x, -0.50392157f), _e372.x);
            let _e382 = fma(2.0078433f, step(_e372.y, -0.50392157f), _e372.y);
            let _e388 = fma(2.0078433f, step(_e372.z, -0.50392157f), _e372.z);
            let _e393 = fma(2.0078433f, step(_e373, -0.50392157f), _e373);
            let _e397 = clamp(fma(-2.0078433f, step(1.5039216f, _e393), _e393), 0f, 1f);
            let _e401 = global.member[_e81].member_4;
            let _e412 = ((((_e401.xyz * _e70.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e376), _e376), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e382), _e382), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e388), _e388), 0f, 1f), _e393).xyz * (1f - _e70.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e416 = vec4<f32>(_e412.x, _e412.y, _e412.z, _e397);
            let _e421 = vec4<f32>(_e416.x, _e416.y, _e416.z, _e397);
            let _e425 = global_3.member[_e71].member_4;
            phi_11577_ = _e421;
            if (_e425 > 0u) {
                let _e446 = (f32(((_e425 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e421, vec4<f32>((f32(((_e425 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e425 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e425 >> u32(8u)) & 255u)) * 0.003921569f), _e446), vec4(_e446));
            }
            let _e451 = phi_11577_;
            phi_11578_ = _e451;
            let _e486 = local_5;
            phi_11579_ = _e486;
            phi_11580_ = true;
            break;
        }
    }
    let _e453 = phi_11578_;
    let _e455 = phi_11579_;
    let _e457 = phi_11580_;
    if !(_e457) {
        discard;
    }
    global_12 = _e453;
    global_13 = _e455;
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
