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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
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
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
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
                        let _e380 = local_2;
                        phi_6579_ = _e380;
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
            let _e255 = global.member[_e69].member;
            let _e258 = fma(_e251.xyz, _e60.xyz, vec3<f32>(0f, 0f, 0f));
            let _e260 = fma(0f, 0f, _e251.w);
            let _e262 = fma(2.0078433f, step(_e260, -0.50392157f), _e260);
            let _e264 = fma(-2.0078433f, step(1.5039216f, _e262), _e262);
            let _e267 = fma(2.0078433f, step(_e258.x, -0.50392157f), _e258.x);
            let _e272 = fma(2.0078433f, step(_e258.y, -0.50392157f), _e258.y);
            let _e277 = fma(2.0078433f, step(_e258.z, -0.50392157f), _e258.z);
            let _e283 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e267), _e267), fma(-2.0078433f, step(1.5039216f, _e272), _e272), fma(-2.0078433f, step(1.5039216f, _e277), _e277), _e264).xyz, _e255.xyz, vec3<f32>(0f, 0f, 0f));
            let _e284 = fma(0f, 0f, _e264);
            let _e287 = fma(2.0078433f, step(_e283.x, -0.50392157f), _e283.x);
            let _e293 = fma(2.0078433f, step(_e283.y, -0.50392157f), _e283.y);
            let _e299 = fma(2.0078433f, step(_e283.z, -0.50392157f), _e283.z);
            let _e304 = fma(2.0078433f, step(_e284, -0.50392157f), _e284);
            let _e309 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e304), _e304), 0f, 1f));
            if (_e309 < 0.003921569f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e314 = global.member[_e69].member_4;
            let _e325 = ((((_e314.xyz * _e60.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e287), _e287), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e293), _e293), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e299), _e299), 0f, 1f), _e304).xyz * (1f - _e60.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e329 = vec4<f32>(_e325.x, _e325.y, _e325.z, 1f);
            let _e335 = vec4<f32>(_e329.x, _e329.y, _e329.z, min(_e309, 0.02745098f));
            let _e339 = global_3.member[_e61].member_4;
            phi_11533_ = _e335;
            if (_e339 > 0u) {
                let _e360 = (f32(((_e339 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e335, vec4<f32>((f32(((_e339 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e339 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e339 >> u32(8u)) & 255u)) * 0.003921569f), _e360), vec4(_e360));
            }
            let _e365 = phi_11533_;
            phi_11534_ = _e365;
            phi_11535_ = true;
            break;
        }
    }
    let _e367 = phi_11534_;
    let _e369 = phi_11535_;
    if !(_e369) {
        discard;
    }
    global_10 = _e367;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e9 = global_10;
    return _e9;
}
