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
@group(1) @binding(8)
var global_5: sampler;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: u32;
var<private> global_10: vec4<f32>;
var<private> global_11: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e58 = global_6;
    let _e59 = global_7;
    let _e60 = global_8;
    let _e61 = global_9;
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
                    let _e113 = ((_e59 * 1f) * vec2<f32>(_e78, _e82));
                    phi_3800_ = _e113;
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
                        let _e136 = textureSampleGrad(global_4, global_5, (_e128 / _e131), (_e64 / _e133), (_e65 / _e133));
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
                        local_2 = _e141;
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
                            let _e161 = (_e149.y - 1i);
                            let _e163 = (_e147 + vec2<i32>(0i, 1i));
                            let _e166 = (((_e163 % _e150) + _e150) % _e150);
                            let _e173 = (_e147 + vec2<i32>(1i, 0i));
                            let _e176 = (((_e173 % _e150) + _e150) % _e150);
                            let _e183 = (_e147 + vec2<i32>(1i, 1i));
                            let _e186 = (((_e183 % _e150) + _e150) % _e150);
                            let _e195 = textureLoad(global_4, vec3<i32>(select((_e155 - _e153), _e153, (_e153 < _e149)).x, clamp(_e147.y, 0i, _e161), 0i).xy, 0i);
                            let _e198 = textureLoad(global_4, vec3<i32>(select((_e155 - _e166), _e166, (_e166 < _e149)).x, clamp(_e163.y, 0i, _e161), 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(select((_e155 - _e176), _e176, (_e176 < _e149)).x, clamp(_e173.y, 0i, _e161), 0i).xy, 0i);
                            let _e204 = textureLoad(global_4, vec3<i32>(select((_e155 - _e186), _e186, (_e186 < _e149)).x, clamp(_e183.y, 0i, _e161), 0i).xy, 0i);
                            let _e206 = (_e128 - vec2<f32>(_e147));
                            let _e224 = mix((mix(_e195, _e201, vec4(_e206.x)) + ((_e198 - _e195) * _e206.y)), (mix(_e204, _e198, vec4((1f - _e206.x))) + ((_e201 - _e204) * (1f - _e206.y))), vec4(step(1f, (_e206.x + _e206.y))));
                            let _e225 = vec4((_e143 == 0u));
                            phi_3923_ = select(_e224, _e139, _e225);
                            phi_3925_ = select(_e141, _e224, _e225);
                            phi_3927_ = (_e143 + 1u);
                        }
                    }
                    if !(_e130) {
                        let _e390 = local_2;
                        phi_6579_ = _e390;
                    } else {
                        let _e233 = local;
                        let _e235 = local_1;
                        phi_6579_ = mix(_e233, _e235, vec4(fract(f32())));
                    }
                    let _e238 = phi_6579_;
                    phi_6594_ = _e238;
                    if ((_e107 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e238.x, _e238.y, _e238.z, select(0f, 1f, ((i32((round((_e238.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e255 = phi_6594_;
                    phi_6595_ = _e255;
                    break;
                }
            }
            let _e257 = phi_6595_;
            let _e261 = global.member[_e69].member;
            let _e264 = fma(_e257.xyz, _e60.xyz, vec3<f32>(0f, 0f, 0f));
            let _e266 = fma(0f, 0f, _e257.w);
            let _e268 = fma(2.0078433f, step(_e266, -0.50392157f), _e266);
            let _e270 = fma(-2.0078433f, step(1.5039216f, _e268), _e268);
            let _e273 = fma(2.0078433f, step(_e264.x, -0.50392157f), _e264.x);
            let _e278 = fma(2.0078433f, step(_e264.y, -0.50392157f), _e264.y);
            let _e283 = fma(2.0078433f, step(_e264.z, -0.50392157f), _e264.z);
            let _e289 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e273), _e273), fma(-2.0078433f, step(1.5039216f, _e278), _e278), fma(-2.0078433f, step(1.5039216f, _e283), _e283), _e270).xyz, _e261.xyz, vec3<f32>(0f, 0f, 0f));
            let _e290 = fma(0f, 0f, _e270);
            let _e293 = fma(2.0078433f, step(_e289.x, -0.50392157f), _e289.x);
            let _e299 = fma(2.0078433f, step(_e289.y, -0.50392157f), _e289.y);
            let _e305 = fma(2.0078433f, step(_e289.z, -0.50392157f), _e289.z);
            let _e310 = fma(2.0078433f, step(_e290, -0.50392157f), _e290);
            let _e314 = clamp(fma(-2.0078433f, step(1.5039216f, _e310), _e310), 0f, 1f);
            let _e318 = global.member[_e69].member_4;
            let _e329 = ((((_e318.xyz * _e60.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e293), _e293), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e299), _e299), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e305), _e305), 0f, 1f), _e310).xyz * (1f - _e60.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e333 = vec4<f32>(_e329.x, _e329.y, _e329.z, _e314);
            let _e343 = vec4<f32>(_e333.x, _e333.y, _e333.z, 0f);
            let _e347 = global_3.member[_e61].member_4;
            phi_11528_ = _e343;
            if (_e347 > 0u) {
                let _e368 = (f32(((_e347 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e343, vec4<f32>((f32(((_e347 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e347 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e347 >> u32(8u)) & 255u)) * 0.003921569f), _e368), vec4(_e368));
            }
            let _e373 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e314);
            phi_11530_ = _e373;
            phi_11531_ = true;
            break;
        }
    }
    let _e375 = phi_11529_;
    let _e377 = phi_11530_;
    let _e379 = phi_11531_;
    if !(_e379) {
        discard;
    }
    global_10 = _e377;
    global_11 = _e375;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e10 = global_10;
    let _e11 = global_11;
    return FragmentOutput(_e10, _e11);
}
