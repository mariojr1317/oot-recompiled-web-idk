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
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;

fn function_() {
    var phi_672_: vec2<f32>;
    var phi_3800_: vec2<f32>;
    var phi_3806_: vec2<f32>;
    var phi_3923_: vec4<f32>;
    var phi_3925_: vec4<f32>;
    var phi_3927_: u32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var phi_6579_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e58 = global_7;
    let _e59 = global_8;
    let _e60 = global_10;
    switch i32(0u) {
        default: {
            let _e63 = dpdx(_e59);
            let _e64 = dpdy(_e59);
            let _e68 = global_3.member[_e60].member;
            if (_e58.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e73 = global_6.member_1;
            let _e74 = _e73.yy;
            let _e76 = global_6.member_2;
            let _e77 = vec2<f32>(_e76, 0f);
            let _e78 = (floor(_e58.xy) + _e77);
            let _e82 = fma(-(floor((_e78 / _e74))), _e74, _e78);
            let _e87 = (select(_e82, (_e82 - _e74), (_e82 > (_e74 - vec2<f32>(0.015625f, 0.015625f)))) - _e77);
            let _e96 = vec2<f32>(_e63.x, _e64.y);
            let _e105 = global_3.member[_e60].member_5;
            let _e109 = global_3.member[_e60].member_6;
            let _e113 = global_3.member[_e60].member_7;
            let _e117 = global_3.member[_e60].member_8;
            let _e118 = vec2<f32>(_e113, _e117);
            phi_672_ = fma(-((vec2<f32>((_e87.x + _e76), _e87.y) % _e74)), _e96, _e59);
            if any((_e118 != vec2<f32>(0f, 0f))) {
                let _e121 = vec2<f32>(_e105, _e109);
                phi_672_ = fma(floor((((_e59 + ((_e63 + _e64) * 0.5f)) - _e121) / (_e118 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e118 == vec2<f32>(0f, 0f)))))), _e118, _e121);
            }
            let _e133 = phi_672_;
            let _e137 = global_3.member[_e60].member_2;
            let _e141 = global_1.member[_e137].member_7;
            let _e145 = global_1.member[_e137].member_8;
            let _e149 = global_1.member[_e137].member_9;
            let _e153 = global_1.member[_e137].member_10;
            let _e154 = global_3.member[_e60].member_2;
            let _e158 = global_2.member[_e154].member;
            let _e162 = global_2.member[_e154].member_1;
            let _e166 = global_2.member[_e154].member_4;
            let _e170 = global_2.member[_e154].member_6;
            let _e172 = ((_e170 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e178 = ((select(_e133, fma(-(min(_e96, vec2<f32>(0f, 0f))), _e74, _e59), vec2(_e172)) * 1f) * vec2<f32>(_e141, _e145));
                    phi_3800_ = _e178;
                    if !(_e172) {
                        phi_3800_ = (round((_e178 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e184 = phi_3800_;
                    phi_3806_ = _e184;
                    if ((_e170 & 32u) != 0u) {
                        phi_3806_ = (_e184 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e189 = phi_3806_;
                    let _e193 = fma(_e189, _e162, ((vec2<f32>(_e149, _e153) * _e158) * vec2<f32>(-0.25f, -0.25f)));
                    let _e195 = ((_e170 & 16u) != 0u);
                    if _e195 {
                        let _e196 = _e166.xy;
                        let _e198 = (_e196 / _e162);
                        let _e201 = textureSampleGrad(global_4, global_5, (_e193 / _e196), (_e63 / _e198), (_e64 / _e198));
                        phi_6595_ = _e201;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e204 = phi_3923_;
                        let _e206 = phi_3925_;
                        let _e208 = phi_3927_;
                        local = _e206;
                        local_1 = _e204;
                        local_2 = _e206;
                        if (_e208 < select(1u, 2u, _e195)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e212 = vec2<i32>(floor(_e193));
                            let _e214 = vec2<i32>(_e166.xy);
                            let _e217 = (_e214.x - 1i);
                            let _e221 = (_e214.y - 1i);
                            let _e223 = (_e212 + vec2<i32>(0i, 1i));
                            let _e228 = (_e212 + vec2<i32>(1i, 0i));
                            let _e233 = (_e212 + vec2<i32>(1i, 1i));
                            let _e240 = textureLoad(global_4, vec3<i32>(clamp(_e212.x, 0i, _e217), clamp(_e212.y, 0i, _e221), 0i).xy, 0i);
                            let _e243 = textureLoad(global_4, vec3<i32>(clamp(_e223.x, 0i, _e217), clamp(_e223.y, 0i, _e221), 0i).xy, 0i);
                            let _e246 = textureLoad(global_4, vec3<i32>(clamp(_e228.x, 0i, _e217), clamp(_e228.y, 0i, _e221), 0i).xy, 0i);
                            let _e249 = textureLoad(global_4, vec3<i32>(clamp(_e233.x, 0i, _e217), clamp(_e233.y, 0i, _e221), 0i).xy, 0i);
                            let _e251 = (_e193 - vec2<f32>(_e212));
                            let _e269 = mix((mix(_e240, _e246, vec4(_e251.x)) + ((_e243 - _e240) * _e251.y)), (mix(_e249, _e243, vec4((1f - _e251.x))) + ((_e246 - _e249) * (1f - _e251.y))), vec4(step(1f, (_e251.x + _e251.y))));
                            let _e270 = vec4((_e208 == 0u));
                            phi_3923_ = select(_e269, _e204, _e270);
                            phi_3925_ = select(_e206, _e269, _e270);
                            phi_3927_ = (_e208 + 1u);
                        }
                    }
                    if !(_e195) {
                        let _e381 = local_2;
                        phi_6579_ = _e381;
                    } else {
                        let _e278 = local;
                        let _e280 = local_1;
                        phi_6579_ = mix(_e278, _e280, vec4(fract(f32())));
                    }
                    let _e283 = phi_6579_;
                    phi_6595_ = _e283;
                    break;
                }
            }
            let _e285 = phi_6595_;
            let _e289 = global.member[_e68].member;
            let _e293 = global.member[_e68].member_3;
            let _e295 = _e293.xyz;
            let _e298 = fma((_e289.xyz - _e295), _e285.xyz, _e295);
            let _e300 = fma(0f, 0f, _e289.w);
            let _e303 = fma(2.0078433f, step(_e298.x, -0.50392157f), _e298.x);
            let _e309 = fma(2.0078433f, step(_e298.y, -0.50392157f), _e298.y);
            let _e315 = fma(2.0078433f, step(_e298.z, -0.50392157f), _e298.z);
            let _e320 = fma(2.0078433f, step(_e300, -0.50392157f), _e300);
            let _e323 = clamp(fma(-2.0078433f, step(1.5039216f, _e320), _e320), 0f, 1f);
            let _e328 = global.member[_e68].member_5[3i];
            if (_e323 < _e328) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e330 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e303), _e303), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e309), _e309), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e315), _e315), 0f, 1f), _e323);
            let _e335 = vec4<f32>(_e330.x, _e330.y, _e330.z, _e323);
            let _e339 = global_3.member[_e60].member_4;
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
    global_11 = _e367;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e9 = global_11;
    return _e9;
}
