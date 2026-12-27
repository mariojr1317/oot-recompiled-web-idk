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
    var phi_6594_: vec4<f32>;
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
    var phi_9495_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e59 = global_8;
    let _e60 = global_9;
    let _e61 = global_11;
    switch i32(0u) {
        default: {
            let _e64 = dpdx(_e60);
            let _e65 = dpdy(_e60);
            let _e69 = global_3.member[_e61].member;
            if (_e59.z > 0.9980469f) {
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
                    let _e111 = (_e60 * 1f);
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
                        let _e558 = local_5;
                        phi_6579_ = _e558;
                    } else {
                        let _e227 = local;
                        let _e229 = local_1;
                        phi_6579_ = mix(_e227, _e229, vec4(fract(f32())));
                    }
                    let _e232 = phi_6579_;
                    phi_6594_ = _e232;
                    if ((_e107 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e232.x, _e232.y, _e232.z, select(0f, 1f, ((i32((round((_e232.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e249 = phi_6594_;
                    phi_6595_ = _e249;
                    break;
                }
            }
            let _e251 = phi_6595_;
            let _e252 = global_3.member[_e61].member_2;
            let _e253 = (_e252 + 1u);
            let _e257 = global_1.member[_e253].member_7;
            let _e261 = global_1.member[_e253].member_8;
            let _e265 = global_1.member[_e253].member_9;
            let _e269 = global_1.member[_e253].member_10;
            let _e270 = global_3.member[_e61].member_2;
            let _e271 = (_e270 + 1u);
            let _e275 = global_2.member[_e271].member;
            let _e279 = global_2.member[_e271].member_1;
            let _e283 = global_2.member[_e271].member_4;
            let _e287 = global_2.member[_e271].member_6;
            switch i32(0u) {
                default: {
                    let _e293 = local_2;
                    let _e294 = (_e293 * vec2<f32>(_e257, _e261));
                    phi_6695_ = _e294;
                    if !(((_e287 & 2u) != 0u)) {
                        phi_6695_ = (round((_e294 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e300 = phi_6695_;
                    phi_6708_ = _e300;
                    if ((_e287 & 32u) != 0u) {
                        phi_6708_ = (_e300 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e305 = phi_6708_;
                    let _e309 = fma(_e305, _e279, ((vec2<f32>(_e265, _e269) * _e275) * vec2<f32>(-0.25f, -0.25f)));
                    let _e311 = ((_e287 & 16u) != 0u);
                    if _e311 {
                        let _e312 = _e283.xy;
                        let _e314 = (_e312 / _e279);
                        let _e317 = textureSampleGrad(global_5, global_7, (_e309 / _e312), (_e64 / _e314), (_e65 / _e314));
                        phi_9496_ = _e317;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e320 = phi_6824_;
                        let _e322 = phi_6826_;
                        let _e324 = phi_6828_;
                        local_3 = _e322;
                        local_4 = _e320;
                        local_6 = _e322;
                        if (_e324 < select(1u, 2u, _e311)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e328 = vec2<i32>(floor(_e309));
                            let _e330 = vec2<i32>(_e283.xy);
                            let _e331 = (vec2<i32>(1i, 1i) * _e330);
                            let _e334 = (((_e328 % _e331) + _e331) % _e331);
                            let _e336 = (_e331 - vec2<i32>(1i, 1i));
                            let _e338 = select((_e336 - _e334), _e334, (_e334 < _e330));
                            let _e342 = ((((_e328 + vec2<i32>(0i, 1i)) % _e331) + _e331) % _e331);
                            let _e345 = select((_e336 - _e342), _e342, (_e342 < _e330));
                            let _e349 = ((((_e328 + vec2<i32>(1i, 0i)) % _e331) + _e331) % _e331);
                            let _e352 = select((_e336 - _e349), _e349, (_e349 < _e330));
                            let _e356 = ((((_e328 + vec2<i32>(1i, 1i)) % _e331) + _e331) % _e331);
                            let _e359 = select((_e336 - _e356), _e356, (_e356 < _e330));
                            let _e364 = textureLoad(global_5, vec3<i32>(_e338.x, _e338.y, 0i).xy, 0i);
                            let _e369 = textureLoad(global_5, vec3<i32>(_e345.x, _e345.y, 0i).xy, 0i);
                            let _e374 = textureLoad(global_5, vec3<i32>(_e352.x, _e352.y, 0i).xy, 0i);
                            let _e379 = textureLoad(global_5, vec3<i32>(_e359.x, _e359.y, 0i).xy, 0i);
                            let _e381 = (_e309 - vec2<f32>(_e328));
                            let _e399 = mix((mix(_e364, _e374, vec4(_e381.x)) + ((_e369 - _e364) * _e381.y)), (mix(_e379, _e369, vec4((1f - _e381.x))) + ((_e374 - _e379) * (1f - _e381.y))), vec4(step(1f, (_e381.x + _e381.y))));
                            let _e400 = vec4((_e324 == 0u));
                            phi_6824_ = select(_e399, _e320, _e400);
                            phi_6826_ = select(_e322, _e399, _e400);
                            phi_6828_ = (_e324 + 1u);
                        }
                    }
                    if !(_e311) {
                        let _e571 = local_6;
                        phi_9480_ = _e571;
                    } else {
                        let _e408 = local_3;
                        let _e410 = local_4;
                        phi_9480_ = mix(_e408, _e410, vec4(fract(f32())));
                    }
                    let _e413 = phi_9480_;
                    phi_9495_ = _e413;
                    if ((_e287 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e413.x, _e413.y, _e413.z, select(0f, 1f, ((i32((round((_e413.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e430 = phi_9495_;
                    phi_9496_ = _e430;
                    break;
                }
            }
            let _e432 = phi_9496_;
            let _e436 = global.member[_e69].member;
            let _e440 = global.member[_e69].member_3;
            let _e441 = _e432.xyz;
            let _e442 = _e251.xyz;
            let _e446 = fma((_e441 - _e442), vec3(_e440.w), _e442);
            let _e450 = fma((_e432.w - _e251.w), _e440.w, _e251.w);
            let _e452 = fma(2.0078433f, step(_e450, -0.50392157f), _e450);
            let _e454 = fma(-2.0078433f, step(1.5039216f, _e452), _e452);
            let _e457 = fma(2.0078433f, step(_e446.x, -0.50392157f), _e446.x);
            let _e462 = fma(2.0078433f, step(_e446.y, -0.50392157f), _e446.y);
            let _e467 = fma(2.0078433f, step(_e446.z, -0.50392157f), _e446.z);
            let _e475 = fma((vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e457), _e457), fma(-2.0078433f, step(1.5039216f, _e462), _e462), fma(-2.0078433f, step(1.5039216f, _e467), _e467), _e454).xyz - _e440.xyz), _e436.xyz, _e441);
            let _e477 = fma(_e454, _e436.w, 0f);
            let _e480 = fma(2.0078433f, step(_e475.x, -0.50392157f), _e475.x);
            let _e486 = fma(2.0078433f, step(_e475.y, -0.50392157f), _e475.y);
            let _e492 = fma(2.0078433f, step(_e475.z, -0.50392157f), _e475.z);
            let _e497 = fma(2.0078433f, step(_e477, -0.50392157f), _e477);
            let _e500 = clamp(fma(-2.0078433f, step(1.5039216f, _e497), _e497), 0f, 1f);
            let _e501 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e480), _e480), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e486), _e486), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e492), _e492), 0f, 1f), _e500);
            let _e511 = vec4<f32>(_e501.x, _e501.y, _e501.z, 0.03137255f);
            let _e515 = global_3.member[_e61].member_4;
            phi_11528_ = _e511;
            if (_e515 > 0u) {
                let _e536 = (f32(((_e515 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e511, vec4<f32>((f32(((_e515 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e515 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e515 >> u32(8u)) & 255u)) * 0.003921569f), _e536), vec4(_e536));
            }
            let _e541 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e500);
            phi_11530_ = _e541;
            phi_11531_ = true;
            break;
        }
    }
    let _e543 = phi_11529_;
    let _e545 = phi_11530_;
    let _e547 = phi_11531_;
    if !(_e547) {
        discard;
    }
    global_12 = _e545;
    global_13 = _e543;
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
