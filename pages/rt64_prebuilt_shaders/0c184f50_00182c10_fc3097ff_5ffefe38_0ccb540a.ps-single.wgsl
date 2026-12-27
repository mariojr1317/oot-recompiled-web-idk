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
    let _e69 = global_11;
    switch i32(0u) {
        default: {
            let _e72 = dpdx(_e67.z);
            let _e73 = dpdy(_e67.z);
            let _e74 = dpdx(_e68);
            let _e75 = dpdy(_e68);
            let _e79 = global_3.member[_e69].member;
            if (_e67.z > 0.9980469f) {
                phi_11578_ = vec4<f32>();
                phi_11579_ = 0f;
                phi_11580_ = false;
                break;
            }
            let _e86 = global_6.member_1[1i];
            let _e88 = max(_e67.z, 0f);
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
                    let _e422 = local_3;
                    phi_595_ = _e422;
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
                    let _e188 = ((_e68 * 1f) * vec2<f32>(_e153, _e157));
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
                            let _e227 = (_e224.x - 1i);
                            let _e231 = (_e224.y - 1i);
                            let _e233 = (_e222 + vec2<i32>(0i, 1i));
                            let _e238 = (_e222 + vec2<i32>(1i, 0i));
                            let _e243 = (_e222 + vec2<i32>(1i, 1i));
                            let _e250 = textureLoad(global_4, vec3<i32>(clamp(_e222.x, 0i, _e227), clamp(_e222.y, 0i, _e231), 0i).xy, 0i);
                            let _e253 = textureLoad(global_4, vec3<i32>(clamp(_e233.x, 0i, _e227), clamp(_e233.y, 0i, _e231), 0i).xy, 0i);
                            let _e256 = textureLoad(global_4, vec3<i32>(clamp(_e238.x, 0i, _e227), clamp(_e238.y, 0i, _e231), 0i).xy, 0i);
                            let _e259 = textureLoad(global_4, vec3<i32>(clamp(_e243.x, 0i, _e227), clamp(_e243.y, 0i, _e231), 0i).xy, 0i);
                            let _e261 = (_e203 - vec2<f32>(_e222));
                            let _e279 = mix((mix(_e250, _e256, vec4(_e261.x)) + ((_e253 - _e250) * _e261.y)), (mix(_e259, _e253, vec4((1f - _e261.x))) + ((_e256 - _e259) * (1f - _e261.y))), vec4(step(1f, (_e261.x + _e261.y))));
                            let _e280 = vec4((_e218 == 0u));
                            phi_3967_ = select(_e279, _e214, _e280);
                            phi_3969_ = select(_e216, _e279, _e280);
                            phi_3971_ = (_e218 + 1u);
                        }
                    }
                    if !(_e205) {
                        let _e438 = local_4;
                        phi_6623_ = _e438;
                    } else {
                        let _e288 = local_1;
                        let _e290 = local_2;
                        phi_6623_ = mix(_e288, _e290, vec4(fract(f32())));
                    }
                    let _e293 = phi_6623_;
                    phi_6638_ = _e293;
                    if ((_e182 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e293.x, _e293.y, _e293.z, select(0f, 1f, ((i32((round((_e293.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e310 = phi_6638_;
                    phi_6639_ = _e310;
                    break;
                }
            }
            let _e312 = phi_6639_;
            let _e316 = global.member[_e79].member;
            let _e320 = global.member[_e79].member_3;
            let _e322 = _e320.xyz;
            let _e325 = fma((_e316.xyz - _e322), _e312.xyz, _e322);
            let _e328 = fma(_e312.w, _e316.w, 0f);
            let _e330 = fma(2.0078433f, step(_e328, -0.50392157f), _e328);
            let _e332 = fma(-2.0078433f, step(1.5039216f, _e330), _e330);
            let _e335 = fma(2.0078433f, step(_e325.x, -0.50392157f), _e325.x);
            let _e340 = fma(2.0078433f, step(_e325.y, -0.50392157f), _e325.y);
            let _e345 = fma(2.0078433f, step(_e325.z, -0.50392157f), _e325.z);
            let _e350 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e335), _e335), fma(-2.0078433f, step(1.5039216f, _e340), _e340), fma(-2.0078433f, step(1.5039216f, _e345), _e345), _e332).xyz);
            let _e351 = fma(0f, 0f, _e332);
            let _e354 = fma(2.0078433f, step(_e350.x, -0.50392157f), _e350.x);
            let _e360 = fma(2.0078433f, step(_e350.y, -0.50392157f), _e350.y);
            let _e366 = fma(2.0078433f, step(_e350.z, -0.50392157f), _e350.z);
            let _e371 = fma(2.0078433f, step(_e351, -0.50392157f), _e351);
            let _e374 = clamp(fma(-2.0078433f, step(1.5039216f, _e371), _e371), 0f, 1f);
            let _e375 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e354), _e354), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e360), _e360), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e366), _e366), 0f, 1f), _e374);
            let _e380 = vec4<f32>(_e375.x, _e375.y, _e375.z, _e374);
            let _e384 = global_3.member[_e69].member_4;
            phi_11577_ = _e380;
            if (_e384 > 0u) {
                let _e405 = (f32(((_e384 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e380, vec4<f32>((f32(((_e384 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e384 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e384 >> u32(8u)) & 255u)) * 0.003921569f), _e405), vec4(_e405));
            }
            let _e410 = phi_11577_;
            phi_11578_ = _e410;
            let _e445 = local_5;
            phi_11579_ = _e445;
            phi_11580_ = true;
            break;
        }
    }
    let _e412 = phi_11578_;
    let _e414 = phi_11579_;
    let _e416 = phi_11580_;
    if !(_e416) {
        discard;
    }
    global_12 = _e412;
    global_13 = _e414;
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
