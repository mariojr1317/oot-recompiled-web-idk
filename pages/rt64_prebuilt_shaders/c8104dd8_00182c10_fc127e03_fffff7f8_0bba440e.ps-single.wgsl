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

    let _e66 = global_8;
    let _e67 = global_9;
    let _e68 = global_10;
    let _e69 = global_11;
    switch i32(0u) {
        default: {
            let _e72 = dpdx(_e66.z);
            let _e73 = dpdy(_e66.z);
            let _e74 = dpdx(_e67);
            let _e75 = dpdy(_e67);
            let _e79 = global_3.member[_e69].member;
            if (_e66.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e86 = global_6.member_1[1i];
            let _e88 = max(_e66.z, 0f);
            let _e90 = global_7.member_1;
            let _e91 = (_e90 != 0u);
            let _e95 = global.member[_e79].member_7;
            phi_586_ = false;
            if (_e95 != 0i) {
                phi_586_ = !(_e91);
            }
            let _e99 = phi_586_;
            let _e100 = select(((abs(_e72) + abs(_e73)) * _e86), 0f, _e99);
            local = array<f32, 4>(0f, 0.5f, 0.75000095f, 0.87500143f);
            if _e91 {
                phi_593_ = (_e88 + _e100);
            } else {
                phi_593_ = (_e88 - _e100);
            }
            let _e104 = phi_593_;
            phi_595_ = _e104;
            phi_598_ = 0u;
            loop {
                let _e106 = phi_595_;
                let _e108 = phi_598_;
                local_5 = _e106;
                if (_e108 < 4u) {
                    let _e114 = (0.0005f / f32((1u << u32((_e108 & 31u)))));
                    let _e116 = local[_e108];
                    if (_e108 < 3u) {
                        let _e120 = local[(_e108 + 1u)];
                        phi_616_ = _e120;
                    } else {
                        phi_616_ = 2f;
                    }
                    let _e122 = phi_616_;
                    phi_621_ = false;
                    if _e91 {
                        phi_621_ = ((_e88 + _e114) >= _e116);
                    }
                    let _e126 = phi_621_;
                    if _e126 {
                        phi_596_ = max(_e106, min((_e88 + _e114), bitcast<f32>((bitcast<u32>(_e122) - 1u))));
                    } else {
                        phi_630_ = false;
                        if !(_e91) {
                            phi_630_ = ((_e88 - _e114) < _e122);
                        }
                        let _e131 = phi_630_;
                        phi_636_ = _e106;
                        if _e131 {
                            phi_636_ = min(_e106, max((_e88 - _e114), _e116));
                        }
                        let _e136 = phi_636_;
                        phi_596_ = _e136;
                    }
                    let _e144 = phi_596_;
                    local_3 = _e144;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e438 = local_3;
                    phi_595_ = _e438;
                    phi_598_ = (_e108 + 1u);
                }
            }
            let _e149 = global_3.member[_e69].member_2;
            let _e153 = global_1.member[_e149].member_7;
            let _e157 = global_1.member[_e149].member_8;
            let _e161 = global_1.member[_e149].member_9;
            let _e165 = global_1.member[_e149].member_10;
            let _e166 = global_3.member[_e69].member_2;
            let _e170 = global_2.member[_e166].member;
            let _e174 = global_2.member[_e166].member_1;
            let _e178 = global_2.member[_e166].member_4;
            let _e182 = global_2.member[_e166].member_6;
            switch i32(0u) {
                default: {
                    let _e188 = ((_e67 * 1f) * vec2<f32>(_e153, _e157));
                    phi_3844_ = _e188;
                    if !(((_e182 & 2u) != 0u)) {
                        phi_3844_ = (round((_e188 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e194 = phi_3844_;
                    phi_3850_ = _e194;
                    if ((_e182 & 32u) != 0u) {
                        phi_3850_ = (_e194 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e199 = phi_3850_;
                    let _e203 = fma(_e199, _e174, ((vec2<f32>(_e161, _e165) * _e170) * vec2<f32>(-0.25f, -0.25f)));
                    let _e205 = ((_e182 & 16u) != 0u);
                    if _e205 {
                        let _e206 = _e178.xy;
                        let _e208 = (_e206 / _e174);
                        let _e211 = textureSampleGrad(global_4, global_5, (_e203 / _e206), (_e74 / _e208), (_e75 / _e208));
                        phi_6639_ = _e211;
                        break;
                    }
                    phi_3967_ = vec4<f32>();
                    phi_3969_ = vec4<f32>();
                    phi_3971_ = 0u;
                    loop {
                        let _e214 = phi_3967_;
                        let _e216 = phi_3969_;
                        let _e218 = phi_3971_;
                        local_1 = _e216;
                        local_2 = _e214;
                        local_4 = _e216;
                        if (_e218 < select(1u, 2u, _e205)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e222 = vec2<i32>(floor(_e203));
                            let _e224 = vec2<i32>(_e178.xy);
                            let _e225 = (vec2<i32>(1i, 1i) * _e224);
                            let _e228 = (((_e222 % _e225) + _e225) % _e225);
                            let _e230 = (_e225 - vec2<i32>(1i, 1i));
                            let _e235 = (_e224.x - 1i);
                            let _e238 = (_e222 + vec2<i32>(0i, 1i));
                            let _e241 = (((_e238 % _e225) + _e225) % _e225);
                            let _e248 = (_e222 + vec2<i32>(1i, 0i));
                            let _e251 = (((_e248 % _e225) + _e225) % _e225);
                            let _e258 = (_e222 + vec2<i32>(1i, 1i));
                            let _e261 = (((_e258 % _e225) + _e225) % _e225);
                            let _e270 = textureLoad(global_4, vec3<i32>(clamp(_e222.x, 0i, _e235), select((_e230 - _e228), _e228, (_e228 < _e224)).y, 0i).xy, 0i);
                            let _e273 = textureLoad(global_4, vec3<i32>(clamp(_e238.x, 0i, _e235), select((_e230 - _e241), _e241, (_e241 < _e224)).y, 0i).xy, 0i);
                            let _e276 = textureLoad(global_4, vec3<i32>(clamp(_e248.x, 0i, _e235), select((_e230 - _e251), _e251, (_e251 < _e224)).y, 0i).xy, 0i);
                            let _e279 = textureLoad(global_4, vec3<i32>(clamp(_e258.x, 0i, _e235), select((_e230 - _e261), _e261, (_e261 < _e224)).y, 0i).xy, 0i);
                            let _e281 = (_e203 - vec2<f32>(_e222));
                            let _e299 = mix((mix(_e270, _e276, vec4(_e281.x)) + ((_e273 - _e270) * _e281.y)), (mix(_e279, _e273, vec4((1f - _e281.x))) + ((_e276 - _e279) * (1f - _e281.y))), vec4(step(1f, (_e281.x + _e281.y))));
                            let _e300 = vec4((_e218 == 0u));
                            phi_3967_ = select(_e299, _e214, _e300);
                            phi_3969_ = select(_e216, _e299, _e300);
                            phi_3971_ = (_e218 + 1u);
                        }
                    }
                    if !(_e205) {
                        let _e454 = local_4;
                        phi_6623_ = _e454;
                    } else {
                        let _e308 = local_1;
                        let _e310 = local_2;
                        phi_6623_ = mix(_e308, _e310, vec4(fract(f32())));
                    }
                    let _e313 = phi_6623_;
                    phi_6639_ = _e313;
                    break;
                }
            }
            let _e315 = phi_6639_;
            let _e319 = global.member[_e79].member;
            let _e322 = fma(_e315.xyz, _e68.xyz, vec3<f32>(0f, 0f, 0f));
            let _e324 = fma(0f, 0f, _e319.w);
            let _e326 = fma(2.0078433f, step(_e324, -0.50392157f), _e324);
            let _e328 = fma(-2.0078433f, step(1.5039216f, _e326), _e326);
            let _e331 = fma(2.0078433f, step(_e322.x, -0.50392157f), _e322.x);
            let _e336 = fma(2.0078433f, step(_e322.y, -0.50392157f), _e322.y);
            let _e341 = fma(2.0078433f, step(_e322.z, -0.50392157f), _e322.z);
            let _e347 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e331), _e331), fma(-2.0078433f, step(1.5039216f, _e336), _e336), fma(-2.0078433f, step(1.5039216f, _e341), _e341), _e328).xyz, _e319.xyz, vec3<f32>(0f, 0f, 0f));
            let _e348 = fma(0f, 0f, _e328);
            let _e351 = fma(2.0078433f, step(_e347.x, -0.50392157f), _e347.x);
            let _e357 = fma(2.0078433f, step(_e347.y, -0.50392157f), _e347.y);
            let _e363 = fma(2.0078433f, step(_e347.z, -0.50392157f), _e347.z);
            let _e368 = fma(2.0078433f, step(_e348, -0.50392157f), _e348);
            let _e372 = clamp(fma(-2.0078433f, step(1.5039216f, _e368), _e368), 0f, 1f);
            let _e376 = global.member[_e79].member_4;
            let _e387 = ((((_e376.xyz * _e68.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e351), _e351), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e357), _e357), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e363), _e363), 0f, 1f), _e368).xyz * (1f - _e68.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e391 = vec4<f32>(_e387.x, _e387.y, _e387.z, _e372);
            let _e396 = vec4<f32>(_e391.x, _e391.y, _e391.z, _e372);
            let _e400 = global_3.member[_e69].member_4;
            phi_11577_ = _e396;
            if (_e400 > 0u) {
                let _e421 = (f32(((_e400 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e396, vec4<f32>((f32(((_e400 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e400 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e400 >> u32(8u)) & 255u)) * 0.003921569f), _e421), vec4(_e421));
            }
            let _e426 = phi_11577_;
            phi_11578_ = _e426;
            let _e460 = local_5;
            phi_11579_ = _e460;
            phi_11580_ = true;
            break;
        }
    }
    let _e428 = phi_11578_;
    let _e430 = phi_11579_;
    let _e432 = phi_11580_;
    if !(_e432) {
        discard;
    }
    global_12 = _e428;
    global_13 = _e430;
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
