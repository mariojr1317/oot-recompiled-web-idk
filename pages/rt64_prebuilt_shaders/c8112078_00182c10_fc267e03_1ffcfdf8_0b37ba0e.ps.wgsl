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

    let _e63 = global_8;
    let _e64 = global_9;
    let _e65 = global_10;
    let _e66 = global_11;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e64);
            let _e70 = dpdy(_e64);
            let _e74 = global_3.member[_e66].member;
            if (_e63.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e79 = global_3.member[_e66].member_2;
            let _e83 = global_1.member[_e79].member_7;
            let _e87 = global_1.member[_e79].member_8;
            let _e91 = global_1.member[_e79].member_9;
            let _e95 = global_1.member[_e79].member_10;
            let _e96 = global_3.member[_e66].member_2;
            let _e100 = global_2.member[_e96].member;
            let _e104 = global_2.member[_e96].member_1;
            let _e108 = global_2.member[_e96].member_4;
            let _e112 = global_2.member[_e96].member_6;
            switch i32(0u) {
                default: {
                    let _e116 = (_e64 * 1f);
                    let _e118 = (_e116 * vec2<f32>(_e83, _e87));
                    phi_3800_ = _e118;
                    local_2 = _e116;
                    if !(((_e112 & 2u) != 0u)) {
                        phi_3800_ = (round((_e118 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e124 = phi_3800_;
                    phi_3806_ = _e124;
                    if ((_e112 & 32u) != 0u) {
                        phi_3806_ = (_e124 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e129 = phi_3806_;
                    let _e133 = fma(_e129, _e104, ((vec2<f32>(_e91, _e95) * _e100) * vec2<f32>(-0.25f, -0.25f)));
                    let _e135 = ((_e112 & 16u) != 0u);
                    if _e135 {
                        let _e136 = _e108.xy;
                        let _e138 = (_e136 / _e104);
                        let _e141 = textureSampleGrad(global_4, global_6, (_e133 / _e136), (_e69 / _e138), (_e70 / _e138));
                        phi_6595_ = _e141;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e144 = phi_3923_;
                        let _e146 = phi_3925_;
                        let _e148 = phi_3927_;
                        local = _e146;
                        local_1 = _e144;
                        local_5 = _e146;
                        if (_e148 < select(1u, 2u, _e135)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e152 = vec2<i32>(floor(_e133));
                            let _e154 = vec2<i32>(_e108.xy);
                            let _e155 = (vec2<i32>(2i, 1i) * _e154);
                            let _e158 = (((_e152 % _e155) + _e155) % _e155);
                            let _e160 = (_e155 - vec2<i32>(1i, 1i));
                            let _e166 = (_e154.y - 1i);
                            let _e168 = (_e152 + vec2<i32>(0i, 1i));
                            let _e171 = (((_e168 % _e155) + _e155) % _e155);
                            let _e178 = (_e152 + vec2<i32>(1i, 0i));
                            let _e181 = (((_e178 % _e155) + _e155) % _e155);
                            let _e188 = (_e152 + vec2<i32>(1i, 1i));
                            let _e191 = (((_e188 % _e155) + _e155) % _e155);
                            let _e200 = textureLoad(global_4, vec3<i32>(select((_e160 - _e158), _e158, (_e158 < _e154)).x, clamp(_e152.y, 0i, _e166), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(select((_e160 - _e171), _e171, (_e171 < _e154)).x, clamp(_e168.y, 0i, _e166), 0i).xy, 0i);
                            let _e206 = textureLoad(global_4, vec3<i32>(select((_e160 - _e181), _e181, (_e181 < _e154)).x, clamp(_e178.y, 0i, _e166), 0i).xy, 0i);
                            let _e209 = textureLoad(global_4, vec3<i32>(select((_e160 - _e191), _e191, (_e191 < _e154)).x, clamp(_e188.y, 0i, _e166), 0i).xy, 0i);
                            let _e211 = (_e133 - vec2<f32>(_e152));
                            let _e229 = mix((mix(_e200, _e206, vec4(_e211.x)) + ((_e203 - _e200) * _e211.y)), (mix(_e209, _e203, vec4((1f - _e211.x))) + ((_e206 - _e209) * (1f - _e211.y))), vec4(step(1f, (_e211.x + _e211.y))));
                            let _e230 = vec4((_e148 == 0u));
                            phi_3923_ = select(_e229, _e144, _e230);
                            phi_3925_ = select(_e146, _e229, _e230);
                            phi_3927_ = (_e148 + 1u);
                        }
                    }
                    if !(_e135) {
                        let _e544 = local_5;
                        phi_6579_ = _e544;
                    } else {
                        let _e238 = local;
                        let _e240 = local_1;
                        phi_6579_ = mix(_e238, _e240, vec4(fract(f32())));
                    }
                    let _e243 = phi_6579_;
                    phi_6595_ = _e243;
                    break;
                }
            }
            let _e245 = phi_6595_;
            let _e246 = global_3.member[_e66].member_2;
            let _e247 = (_e246 + 1u);
            let _e251 = global_1.member[_e247].member_7;
            let _e255 = global_1.member[_e247].member_8;
            let _e259 = global_1.member[_e247].member_9;
            let _e263 = global_1.member[_e247].member_10;
            let _e264 = global_3.member[_e66].member_2;
            let _e265 = (_e264 + 1u);
            let _e269 = global_2.member[_e265].member;
            let _e273 = global_2.member[_e265].member_1;
            let _e277 = global_2.member[_e265].member_4;
            let _e281 = global_2.member[_e265].member_6;
            switch i32(0u) {
                default: {
                    let _e287 = local_2;
                    let _e288 = (_e287 * vec2<f32>(_e251, _e255));
                    phi_6695_ = _e288;
                    if !(((_e281 & 2u) != 0u)) {
                        phi_6695_ = (round((_e288 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e294 = phi_6695_;
                    phi_6708_ = _e294;
                    if ((_e281 & 32u) != 0u) {
                        phi_6708_ = (_e294 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e299 = phi_6708_;
                    let _e303 = fma(_e299, _e273, ((vec2<f32>(_e259, _e263) * _e269) * vec2<f32>(-0.25f, -0.25f)));
                    let _e305 = ((_e281 & 16u) != 0u);
                    if _e305 {
                        let _e306 = _e277.xy;
                        let _e308 = (_e306 / _e273);
                        let _e311 = textureSampleGrad(global_5, global_7, (_e303 / _e306), (_e69 / _e308), (_e70 / _e308));
                        phi_9496_ = _e311;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e314 = phi_6824_;
                        let _e316 = phi_6826_;
                        let _e318 = phi_6828_;
                        local_3 = _e316;
                        local_4 = _e314;
                        local_6 = _e316;
                        if (_e318 < select(1u, 2u, _e305)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e322 = vec2<i32>(floor(_e303));
                            let _e324 = vec2<i32>(_e277.xy);
                            let _e325 = (vec2<i32>(2i, 1i) * _e324);
                            let _e328 = (((_e322 % _e325) + _e325) % _e325);
                            let _e330 = (_e325 - vec2<i32>(1i, 1i));
                            let _e336 = (_e324.y - 1i);
                            let _e338 = (_e322 + vec2<i32>(0i, 1i));
                            let _e341 = (((_e338 % _e325) + _e325) % _e325);
                            let _e348 = (_e322 + vec2<i32>(1i, 0i));
                            let _e351 = (((_e348 % _e325) + _e325) % _e325);
                            let _e358 = (_e322 + vec2<i32>(1i, 1i));
                            let _e361 = (((_e358 % _e325) + _e325) % _e325);
                            let _e370 = textureLoad(global_5, vec3<i32>(select((_e330 - _e328), _e328, (_e328 < _e324)).x, clamp(_e322.y, 0i, _e336), 0i).xy, 0i);
                            let _e373 = textureLoad(global_5, vec3<i32>(select((_e330 - _e341), _e341, (_e341 < _e324)).x, clamp(_e338.y, 0i, _e336), 0i).xy, 0i);
                            let _e376 = textureLoad(global_5, vec3<i32>(select((_e330 - _e351), _e351, (_e351 < _e324)).x, clamp(_e348.y, 0i, _e336), 0i).xy, 0i);
                            let _e379 = textureLoad(global_5, vec3<i32>(select((_e330 - _e361), _e361, (_e361 < _e324)).x, clamp(_e358.y, 0i, _e336), 0i).xy, 0i);
                            let _e381 = (_e303 - vec2<f32>(_e322));
                            let _e399 = mix((mix(_e370, _e376, vec4(_e381.x)) + ((_e373 - _e370) * _e381.y)), (mix(_e379, _e373, vec4((1f - _e381.x))) + ((_e376 - _e379) * (1f - _e381.y))), vec4(step(1f, (_e381.x + _e381.y))));
                            let _e400 = vec4((_e318 == 0u));
                            phi_6824_ = select(_e399, _e314, _e400);
                            phi_6826_ = select(_e316, _e399, _e400);
                            phi_6828_ = (_e318 + 1u);
                        }
                    }
                    if !(_e305) {
                        let _e556 = local_6;
                        phi_9480_ = _e556;
                    } else {
                        let _e408 = local_3;
                        let _e410 = local_4;
                        phi_9480_ = mix(_e408, _e410, vec4(fract(f32())));
                    }
                    let _e413 = phi_9480_;
                    phi_9496_ = _e413;
                    break;
                }
            }
            let _e415 = phi_9496_;
            let _e419 = global.member[_e74].member;
            let _e423 = global.member[_e74].member_3;
            let _e425 = _e245.xyz;
            let _e429 = fma((_e415.xyz - _e425), vec3(_e423.w), _e425);
            let _e430 = fma(0f, 0f, 1f);
            let _e432 = fma(2.0078433f, step(_e430, -0.50392157f), _e430);
            let _e437 = fma(2.0078433f, step(_e429.x, -0.50392157f), _e429.x);
            let _e442 = fma(2.0078433f, step(_e429.y, -0.50392157f), _e429.y);
            let _e447 = fma(2.0078433f, step(_e429.z, -0.50392157f), _e429.z);
            let _e453 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e437), _e437), fma(-2.0078433f, step(1.5039216f, _e442), _e442), fma(-2.0078433f, step(1.5039216f, _e447), _e447), fma(-2.0078433f, step(1.5039216f, _e432), _e432)).xyz, _e419.xyz, vec3<f32>(0f, 0f, 0f));
            let _e456 = fma(2.0078433f, step(_e453.x, -0.50392157f), _e453.x);
            let _e462 = fma(2.0078433f, step(_e453.y, -0.50392157f), _e453.y);
            let _e468 = fma(2.0078433f, step(_e453.z, -0.50392157f), _e453.z);
            let _e476 = global.member[_e74].member_4;
            let _e487 = ((((_e476.xyz * _e65.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e456), _e456), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e462), _e462), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e468), _e468), 0f, 1f), f32()).xyz * (1f - _e65.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e491 = vec4<f32>(_e487.x, _e487.y, _e487.z, 1f);
            let _e497 = vec4<f32>(_e491.x, _e491.y, _e491.z, min(0.03137255f, 0.02745098f));
            let _e501 = global_3.member[_e66].member_4;
            phi_11528_ = _e497;
            if (_e501 > 0u) {
                let _e522 = (f32(((_e501 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e497, vec4<f32>((f32(((_e501 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e501 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e501 >> u32(8u)) & 255u)) * 0.003921569f), _e522), vec4(_e522));
            }
            let _e527 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e527;
            phi_11531_ = true;
            break;
        }
    }
    let _e529 = phi_11529_;
    let _e531 = phi_11530_;
    let _e533 = phi_11531_;
    if !(_e533) {
        discard;
    }
    global_12 = _e531;
    global_13 = _e529;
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
