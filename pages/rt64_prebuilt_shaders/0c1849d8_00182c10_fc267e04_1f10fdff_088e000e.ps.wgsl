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

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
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
@group(1) @binding(1)
var global_5: texture_2d<f32>;
@group(1) @binding(8)
var global_6: sampler;
@group(1) @binding(9)
var global_7: sampler;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: u32;
var<private> global_12: vec4<f32>;
var<private> global_13: vec4<f32>;

fn function_() {
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var local_2: vec2<f32>;
    var phi_6695_: vec2<f32>;
    var phi_6708_: vec2<f32>;
    var phi_6824_: vec4<f32>;
    var phi_6826_: vec4<f32>;
    var phi_6828_: u32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var phi_9480_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e58 = global_8;
    let _e59 = global_9;
    let _e60 = global_10;
    let _e61 = global_11;
    switch i32(0u) {
        default: {
            let _e64 = dpdx(_e59);
            let _e65 = dpdy(_e59);
            let _e69 = global_3.member[_e61].member;
            if (_e58.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e74 = global_3.member[_e61].member_2;
            let _e78 = global_1.member[_e74].member_7;
            let _e82 = global_1.member[_e74].member_8;
            let _e86 = global_1.member[_e74].member_9;
            let _e90 = global_1.member[_e74].member_10;
            let _e91 = global_3.member[_e61].member_2;
            let _e95 = global_2.member[_e91].member;
            let _e99 = global_2.member[_e91].member_1;
            let _e103 = global_2.member[_e91].member_4;
            let _e107 = global_2.member[_e91].member_6;
            switch i32(0u) {
                default: {
                    let _e111 = (_e59 * 1f);
                    let _e113 = (_e111 * vec2<f32>(_e78, _e82));
                    phi_3800_ = _e113;
                    local_2 = _e111;
                    if !(((_e107 & 2u) != 0u)) {
                        phi_3800_ = (round((_e113 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e119 = phi_3800_;
                    phi_3806_ = _e119;
                    if ((_e107 & 32u) != 0u) {
                        phi_3806_ = (_e119 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e124 = phi_3806_;
                    let _e128 = fma(_e124, _e99, ((vec2<f32>(_e86, _e90) * _e95) * vec2<f32>(-0.25f, -0.25f)));
                    let _e130 = ((_e107 & 16u) != 0u);
                    if _e130 {
                        let _e131 = _e103.xy;
                        let _e133 = (_e131 / _e99);
                        let _e136 = textureSampleGrad(global_4, global_6, (_e128 / _e131), (_e64 / _e133), (_e65 / _e133));
                        phi_6595_ = _e136;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e139 = phi_3923_;
                        let _e141 = phi_3925_;
                        let _e143 = phi_3927_;
                        local = _e141;
                        local_1 = _e139;
                        local_5 = _e141;
                        if (_e143 < select(1u, 2u, _e130)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e147 = vec2<i32>(floor(_e128));
                            let _e149 = vec2<i32>(_e103.xy);
                            let _e150 = (vec2<i32>(1i, 1i) * _e149);
                            let _e153 = (((_e147 % _e150) + _e150) % _e150);
                            let _e155 = (_e150 - vec2<i32>(1i, 1i));
                            let _e157 = select((_e155 - _e153), _e153, (_e153 < _e149));
                            let _e161 = ((((_e147 + vec2<i32>(0i, 1i)) % _e150) + _e150) % _e150);
                            let _e164 = select((_e155 - _e161), _e161, (_e161 < _e149));
                            let _e168 = ((((_e147 + vec2<i32>(1i, 0i)) % _e150) + _e150) % _e150);
                            let _e171 = select((_e155 - _e168), _e168, (_e168 < _e149));
                            let _e175 = ((((_e147 + vec2<i32>(1i, 1i)) % _e150) + _e150) % _e150);
                            let _e178 = select((_e155 - _e175), _e175, (_e175 < _e149));
                            let _e183 = textureLoad(global_4, vec3<i32>(_e157.x, _e157.y, 0i).xy, 0i);
                            let _e188 = textureLoad(global_4, vec3<i32>(_e164.x, _e164.y, 0i).xy, 0i);
                            let _e193 = textureLoad(global_4, vec3<i32>(_e171.x, _e171.y, 0i).xy, 0i);
                            let _e198 = textureLoad(global_4, vec3<i32>(_e178.x, _e178.y, 0i).xy, 0i);
                            let _e200 = (_e128 - vec2<f32>(_e147));
                            let _e218 = mix((mix(_e183, _e193, vec4(_e200.x)) + ((_e188 - _e183) * _e200.y)), (mix(_e198, _e188, vec4((1f - _e200.x))) + ((_e193 - _e198) * (1f - _e200.y))), vec4(step(1f, (_e200.x + _e200.y))));
                            let _e219 = vec4((_e143 == 0u));
                            phi_3923_ = select(_e218, _e139, _e219);
                            phi_3925_ = select(_e141, _e218, _e219);
                            phi_3927_ = (_e143 + 1u);
                        }
                    }
                    if !(_e130) {
                        let _e515 = local_5;
                        phi_6579_ = _e515;
                    } else {
                        let _e227 = local;
                        let _e229 = local_1;
                        phi_6579_ = mix(_e227, _e229, vec4(fract(f32())));
                    }
                    let _e232 = phi_6579_;
                    phi_6595_ = _e232;
                    break;
                }
            }
            let _e234 = phi_6595_;
            let _e235 = global_3.member[_e61].member_2;
            let _e236 = (_e235 + 1u);
            let _e240 = global_1.member[_e236].member_7;
            let _e244 = global_1.member[_e236].member_8;
            let _e248 = global_1.member[_e236].member_9;
            let _e252 = global_1.member[_e236].member_10;
            let _e253 = global_3.member[_e61].member_2;
            let _e254 = (_e253 + 1u);
            let _e258 = global_2.member[_e254].member;
            let _e262 = global_2.member[_e254].member_1;
            let _e266 = global_2.member[_e254].member_4;
            let _e270 = global_2.member[_e254].member_6;
            switch i32(0u) {
                default: {
                    let _e276 = local_2;
                    let _e277 = (_e276 * vec2<f32>(_e240, _e244));
                    phi_6695_ = _e277;
                    if !(((_e270 & 2u) != 0u)) {
                        phi_6695_ = (round((_e277 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e283 = phi_6695_;
                    phi_6708_ = _e283;
                    if ((_e270 & 32u) != 0u) {
                        phi_6708_ = (_e283 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e288 = phi_6708_;
                    let _e292 = fma(_e288, _e262, ((vec2<f32>(_e248, _e252) * _e258) * vec2<f32>(-0.25f, -0.25f)));
                    let _e294 = ((_e270 & 16u) != 0u);
                    if _e294 {
                        let _e295 = _e266.xy;
                        let _e297 = (_e295 / _e262);
                        let _e300 = textureSampleGrad(global_5, global_7, (_e292 / _e295), (_e64 / _e297), (_e65 / _e297));
                        phi_9496_ = _e300;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e303 = phi_6824_;
                        let _e305 = phi_6826_;
                        let _e307 = phi_6828_;
                        local_3 = _e305;
                        local_4 = _e303;
                        local_6 = _e305;
                        if (_e307 < select(1u, 2u, _e294)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e311 = vec2<i32>(floor(_e292));
                            let _e313 = vec2<i32>(_e266.xy);
                            let _e314 = (vec2<i32>(1i, 1i) * _e313);
                            let _e317 = (((_e311 % _e314) + _e314) % _e314);
                            let _e319 = (_e314 - vec2<i32>(1i, 1i));
                            let _e321 = select((_e319 - _e317), _e317, (_e317 < _e313));
                            let _e325 = ((((_e311 + vec2<i32>(0i, 1i)) % _e314) + _e314) % _e314);
                            let _e328 = select((_e319 - _e325), _e325, (_e325 < _e313));
                            let _e332 = ((((_e311 + vec2<i32>(1i, 0i)) % _e314) + _e314) % _e314);
                            let _e335 = select((_e319 - _e332), _e332, (_e332 < _e313));
                            let _e339 = ((((_e311 + vec2<i32>(1i, 1i)) % _e314) + _e314) % _e314);
                            let _e342 = select((_e319 - _e339), _e339, (_e339 < _e313));
                            let _e347 = textureLoad(global_5, vec3<i32>(_e321.x, _e321.y, 0i).xy, 0i);
                            let _e352 = textureLoad(global_5, vec3<i32>(_e328.x, _e328.y, 0i).xy, 0i);
                            let _e357 = textureLoad(global_5, vec3<i32>(_e335.x, _e335.y, 0i).xy, 0i);
                            let _e362 = textureLoad(global_5, vec3<i32>(_e342.x, _e342.y, 0i).xy, 0i);
                            let _e364 = (_e292 - vec2<f32>(_e311));
                            let _e382 = mix((mix(_e347, _e357, vec4(_e364.x)) + ((_e352 - _e347) * _e364.y)), (mix(_e362, _e352, vec4((1f - _e364.x))) + ((_e357 - _e362) * (1f - _e364.y))), vec4(step(1f, (_e364.x + _e364.y))));
                            let _e383 = vec4((_e307 == 0u));
                            phi_6824_ = select(_e382, _e303, _e383);
                            phi_6826_ = select(_e305, _e382, _e383);
                            phi_6828_ = (_e307 + 1u);
                        }
                    }
                    if !(_e294) {
                        let _e527 = local_6;
                        phi_9480_ = _e527;
                    } else {
                        let _e391 = local_3;
                        let _e393 = local_4;
                        phi_9480_ = mix(_e391, _e393, vec4(fract(f32())));
                    }
                    let _e396 = phi_9480_;
                    phi_9496_ = _e396;
                    break;
                }
            }
            let _e398 = phi_9496_;
            let _e402 = global.member[_e69].member_3;
            let _e404 = _e234.xyz;
            let _e408 = fma((_e398.xyz - _e404), vec3(_e402.w), _e404);
            let _e409 = fma(0f, 0f, 1f);
            let _e411 = fma(2.0078433f, step(_e409, -0.50392157f), _e409);
            let _e413 = fma(-2.0078433f, step(1.5039216f, _e411), _e411);
            let _e416 = fma(2.0078433f, step(_e408.x, -0.50392157f), _e408.x);
            let _e421 = fma(2.0078433f, step(_e408.y, -0.50392157f), _e408.y);
            let _e426 = fma(2.0078433f, step(_e408.z, -0.50392157f), _e408.z);
            let _e432 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e416), _e416), fma(-2.0078433f, step(1.5039216f, _e421), _e421), fma(-2.0078433f, step(1.5039216f, _e426), _e426), _e413).xyz, _e60.xyz, vec3<f32>(0f, 0f, 0f));
            let _e434 = fma(_e413, _e60.w, 0f);
            let _e437 = fma(2.0078433f, step(_e432.x, -0.50392157f), _e432.x);
            let _e443 = fma(2.0078433f, step(_e432.y, -0.50392157f), _e432.y);
            let _e449 = fma(2.0078433f, step(_e432.z, -0.50392157f), _e432.z);
            let _e454 = fma(2.0078433f, step(_e434, -0.50392157f), _e434);
            let _e457 = clamp(fma(-2.0078433f, step(1.5039216f, _e454), _e454), 0f, 1f);
            let _e458 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e437), _e437), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e443), _e443), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e449), _e449), 0f, 1f), _e457);
            let _e468 = vec4<f32>(_e458.x, _e458.y, _e458.z, 0.03137255f);
            let _e472 = global_3.member[_e61].member_4;
            phi_11528_ = _e468;
            if (_e472 > 0u) {
                let _e493 = (f32(((_e472 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e468, vec4<f32>((f32(((_e472 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e472 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e472 >> u32(8u)) & 255u)) * 0.003921569f), _e493), vec4(_e493));
            }
            let _e498 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e457);
            phi_11530_ = _e498;
            phi_11531_ = true;
            break;
        }
    }
    let _e500 = phi_11529_;
    let _e502 = phi_11530_;
    let _e504 = phi_11531_;
    if !(_e504) {
        discard;
    }
    global_12 = _e502;
    global_13 = _e500;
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
