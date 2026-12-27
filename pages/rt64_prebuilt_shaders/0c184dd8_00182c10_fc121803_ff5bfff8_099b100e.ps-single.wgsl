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
                    let _e442 = local_3;
                    phi_595_ = _e442;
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
                            let _e236 = (_e224.y - 1i);
                            let _e238 = (_e222 + vec2<i32>(0i, 1i));
                            let _e241 = (((_e238 % _e225) + _e225) % _e225);
                            let _e248 = (_e222 + vec2<i32>(1i, 0i));
                            let _e251 = (((_e248 % _e225) + _e225) % _e225);
                            let _e258 = (_e222 + vec2<i32>(1i, 1i));
                            let _e261 = (((_e258 % _e225) + _e225) % _e225);
                            let _e270 = textureLoad(global_4, vec3<i32>(select((_e230 - _e228), _e228, (_e228 < _e224)).x, clamp(_e222.y, 0i, _e236), 0i).xy, 0i);
                            let _e273 = textureLoad(global_4, vec3<i32>(select((_e230 - _e241), _e241, (_e241 < _e224)).x, clamp(_e238.y, 0i, _e236), 0i).xy, 0i);
                            let _e276 = textureLoad(global_4, vec3<i32>(select((_e230 - _e251), _e251, (_e251 < _e224)).x, clamp(_e248.y, 0i, _e236), 0i).xy, 0i);
                            let _e279 = textureLoad(global_4, vec3<i32>(select((_e230 - _e261), _e261, (_e261 < _e224)).x, clamp(_e258.y, 0i, _e236), 0i).xy, 0i);
                            let _e281 = (_e203 - vec2<f32>(_e222));
                            let _e299 = mix((mix(_e270, _e276, vec4(_e281.x)) + ((_e273 - _e270) * _e281.y)), (mix(_e279, _e273, vec4((1f - _e281.x))) + ((_e276 - _e279) * (1f - _e281.y))), vec4(step(1f, (_e281.x + _e281.y))));
                            let _e300 = vec4((_e218 == 0u));
                            phi_3967_ = select(_e299, _e214, _e300);
                            phi_3969_ = select(_e216, _e299, _e300);
                            phi_3971_ = (_e218 + 1u);
                        }
                    }
                    if !(_e205) {
                        let _e458 = local_4;
                        phi_6623_ = _e458;
                    } else {
                        let _e308 = local_1;
                        let _e310 = local_2;
                        phi_6623_ = mix(_e308, _e310, vec4(fract(f32())));
                    }
                    let _e313 = phi_6623_;
                    phi_6638_ = _e313;
                    if ((_e182 & 1u) != 0u) {
                        phi_6638_ = vec4<f32>(_e313.x, _e313.y, _e313.z, select(0f, 1f, ((i32((round((_e313.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e330 = phi_6638_;
                    phi_6639_ = _e330;
                    break;
                }
            }
            let _e332 = phi_6639_;
            let _e336 = global.member[_e79].member;
            let _e341 = global.member[_e79].member_1[0i];
            let _e344 = fma(_e332.xyz, _e68.xyz, vec3<f32>(0f, 0f, 0f));
            let _e347 = fma(_e332.w, _e68.w, 0f);
            let _e349 = fma(2.0078433f, step(_e347, -0.50392157f), _e347);
            let _e351 = fma(-2.0078433f, step(1.5039216f, _e349), _e349);
            let _e354 = fma(2.0078433f, step(_e344.x, -0.50392157f), _e344.x);
            let _e359 = fma(2.0078433f, step(_e344.y, -0.50392157f), _e344.y);
            let _e364 = fma(2.0078433f, step(_e344.z, -0.50392157f), _e344.z);
            let _e370 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e354), _e354), fma(-2.0078433f, step(1.5039216f, _e359), _e359), fma(-2.0078433f, step(1.5039216f, _e364), _e364), _e351).xyz, _e336.xyz, vec3<f32>(0f, 0f, 0f));
            let _e371 = fma(_e332.w, _e341, _e351);
            let _e374 = fma(2.0078433f, step(_e370.x, -0.50392157f), _e370.x);
            let _e380 = fma(2.0078433f, step(_e370.y, -0.50392157f), _e370.y);
            let _e386 = fma(2.0078433f, step(_e370.z, -0.50392157f), _e370.z);
            let _e391 = fma(2.0078433f, step(_e371, -0.50392157f), _e371);
            let _e394 = clamp(fma(-2.0078433f, step(1.5039216f, _e391), _e391), 0f, 1f);
            let _e395 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e374), _e374), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e380), _e380), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e386), _e386), 0f, 1f), _e394);
            let _e400 = vec4<f32>(_e395.x, _e395.y, _e395.z, _e394);
            let _e404 = global_3.member[_e69].member_4;
            phi_11577_ = _e400;
            if (_e404 > 0u) {
                let _e425 = (f32(((_e404 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11577_ = mix(_e400, vec4<f32>((f32(((_e404 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e404 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e404 >> u32(8u)) & 255u)) * 0.003921569f), _e425), vec4(_e425));
            }
            let _e430 = phi_11577_;
            phi_11578_ = _e430;
            let _e465 = local_5;
            phi_11579_ = _e465;
            phi_11580_ = true;
            break;
        }
    }
    let _e432 = phi_11578_;
    let _e434 = phi_11579_;
    let _e436 = phi_11580_;
    if !(_e436) {
        discard;
    }
    global_12 = _e432;
    global_13 = _e434;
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
