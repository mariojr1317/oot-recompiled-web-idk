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
                    let _e427 = local_3;
                    phi_595_ = _e427;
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
                            let _e234 = select((_e232 - _e230), _e230, (_e230 < _e226));
                            let _e238 = ((((_e224 + vec2<i32>(0i, 1i)) % _e227) + _e227) % _e227);
                            let _e241 = select((_e232 - _e238), _e238, (_e238 < _e226));
                            let _e245 = ((((_e224 + vec2<i32>(1i, 0i)) % _e227) + _e227) % _e227);
                            let _e248 = select((_e232 - _e245), _e245, (_e245 < _e226));
                            let _e252 = ((((_e224 + vec2<i32>(1i, 1i)) % _e227) + _e227) % _e227);
                            let _e255 = select((_e232 - _e252), _e252, (_e252 < _e226));
                            let _e260 = textureLoad(global_4, vec3<i32>(_e234.x, _e234.y, 0i).xy, 0i);
                            let _e265 = textureLoad(global_4, vec3<i32>(_e241.x, _e241.y, 0i).xy, 0i);
                            let _e270 = textureLoad(global_4, vec3<i32>(_e248.x, _e248.y, 0i).xy, 0i);
                            let _e275 = textureLoad(global_4, vec3<i32>(_e255.x, _e255.y, 0i).xy, 0i);
                            let _e277 = (_e205 - vec2<f32>(_e224));
                            let _e295 = mix((mix(_e260, _e270, vec4(_e277.x)) + ((_e265 - _e260) * _e277.y)), (mix(_e275, _e265, vec4((1f - _e277.x))) + ((_e270 - _e275) * (1f - _e277.y))), vec4(step(1f, (_e277.x + _e277.y))));
                            let _e296 = vec4((_e220 == 0u));
                            phi_3967_ = select(_e295, _e216, _e296);
                            phi_3969_ = select(_e218, _e295, _e296);
                            phi_3971_ = (_e220 + 1u);
                        }
                    }
                    if !(_e207) {
                        let _e443 = local_4;
                        phi_6623_ = _e443;
                    } else {
                        let _e304 = local_1;
                        let _e306 = local_2;
                        phi_6623_ = mix(_e304, _e306, vec4(fract(f32())));
                    }
                    let _e309 = phi_6623_;
                    phi_6639_ = _e309;
                    break;
                }
            }
            let _e311 = phi_6639_;
            let _e315 = global.member[_e81].member;
            let _e318 = fma(_e311.xyz, _e70.xyz, vec3<f32>(0f, 0f, 0f));
            let _e319 = fma(0f, 0f, 1f);
            let _e321 = fma(2.0078433f, step(_e319, -0.50392157f), _e319);
            let _e326 = fma(2.0078433f, step(_e318.x, -0.50392157f), _e318.x);
            let _e331 = fma(2.0078433f, step(_e318.y, -0.50392157f), _e318.y);
            let _e336 = fma(2.0078433f, step(_e318.z, -0.50392157f), _e318.z);
            let _e342 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e326), _e326), fma(-2.0078433f, step(1.5039216f, _e331), _e331), fma(-2.0078433f, step(1.5039216f, _e336), _e336), fma(-2.0078433f, step(1.5039216f, _e321), _e321)).xyz, _e315.xyz, vec3<f32>(0f, 0f, 0f));
            let _e345 = fma(2.0078433f, step(_e342.x, -0.50392157f), _e342.x);
            let _e351 = fma(2.0078433f, step(_e342.y, -0.50392157f), _e342.y);
            let _e357 = fma(2.0078433f, step(_e342.z, -0.50392157f), _e342.z);
            let _e365 = global.member[_e81].member_4;
            let _e376 = ((((_e365.xyz * _e70.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e345), _e345), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e351), _e351), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e357), _e357), 0f, 1f), f32()).xyz * (1f - _e70.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e380 = vec4<f32>(_e376.x, _e376.y, _e376.z, 1f);
            let _e385 = vec4<f32>(_e380.x, _e380.y, _e380.z, 0.03137255f);
            let _e389 = global_3.member[_e71].member_4;
            phi_11577_ = _e385;
            if (_e389 > 0u) {
                let _e410 = (f32(((_e389 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e385, vec4<f32>((f32(((_e389 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e389 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e389 >> u32(8u)) & 255u)) * 0.003921569f), _e410), vec4(_e410));
            }
            let _e415 = phi_11577_;
            phi_11578_ = _e415;
            let _e449 = local_5;
            phi_11579_ = _e449;
            phi_11580_ = true;
            break;
        }
    }
    let _e417 = phi_11578_;
    let _e419 = phi_11579_;
    let _e421 = phi_11580_;
    if !(_e421) {
        discard;
    }
    global_12 = _e417;
    global_13 = _e419;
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
