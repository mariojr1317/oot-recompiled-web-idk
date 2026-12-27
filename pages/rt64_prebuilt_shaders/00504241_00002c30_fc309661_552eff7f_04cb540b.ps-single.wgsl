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
    var phi_6594_: vec4<f32>;
    var phi_6595_: vec4<f32>;
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e60 = global_7;
    let _e61 = global_8;
    let _e62 = global_10;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e75 = global_6.member_1;
            let _e76 = _e75.yy;
            let _e78 = global_6.member_2;
            let _e79 = vec2<f32>(_e78, 0f);
            let _e80 = (floor(_e60.xy) + _e79);
            let _e84 = fma(-(floor((_e80 / _e76))), _e76, _e80);
            let _e89 = (select(_e84, (_e84 - _e76), (_e84 > (_e76 - vec2<f32>(0.015625f, 0.015625f)))) - _e79);
            let _e98 = vec2<f32>(_e65.x, _e66.y);
            let _e107 = global_3.member[_e62].member_5;
            let _e111 = global_3.member[_e62].member_6;
            let _e115 = global_3.member[_e62].member_7;
            let _e119 = global_3.member[_e62].member_8;
            let _e120 = vec2<f32>(_e115, _e119);
            phi_672_ = fma(-((vec2<f32>((_e89.x + _e78), _e89.y) % _e76)), _e98, _e61);
            if any((_e120 != vec2<f32>(0f, 0f))) {
                let _e123 = vec2<f32>(_e107, _e111);
                phi_672_ = fma(floor((((_e61 + ((_e65 + _e66) * 0.5f)) - _e123) / (_e120 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e120 == vec2<f32>(0f, 0f)))))), _e120, _e123);
            }
            let _e135 = phi_672_;
            let _e139 = global_3.member[_e62].member_2;
            let _e143 = global_1.member[_e139].member_7;
            let _e147 = global_1.member[_e139].member_8;
            let _e151 = global_1.member[_e139].member_9;
            let _e155 = global_1.member[_e139].member_10;
            let _e156 = global_3.member[_e62].member_2;
            let _e160 = global_2.member[_e156].member;
            let _e164 = global_2.member[_e156].member_1;
            let _e168 = global_2.member[_e156].member_4;
            let _e172 = global_2.member[_e156].member_6;
            let _e174 = ((_e172 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e180 = ((select(_e135, fma(-(min(_e98, vec2<f32>(0f, 0f))), _e76, _e61), vec2(_e174)) * 1f) * vec2<f32>(_e143, _e147));
                    phi_3800_ = _e180;
                    if !(_e174) {
                        phi_3800_ = (round((_e180 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e186 = phi_3800_;
                    phi_3806_ = _e186;
                    if ((_e172 & 32u) != 0u) {
                        phi_3806_ = (_e186 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e191 = phi_3806_;
                    let _e195 = fma(_e191, _e164, ((vec2<f32>(_e151, _e155) * _e160) * vec2<f32>(-0.25f, -0.25f)));
                    let _e197 = ((_e172 & 16u) != 0u);
                    if _e197 {
                        let _e198 = _e168.xy;
                        let _e200 = (_e198 / _e164);
                        let _e203 = textureSampleGrad(global_4, global_5, (_e195 / _e198), (_e65 / _e200), (_e66 / _e200));
                        phi_6595_ = _e203;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e206 = phi_3923_;
                        let _e208 = phi_3925_;
                        let _e210 = phi_3927_;
                        local = _e208;
                        local_1 = _e206;
                        local_2 = _e208;
                        if (_e210 < select(1u, 2u, _e197)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e214 = vec2<i32>(floor(_e195));
                            let _e216 = vec2<i32>(_e168.xy);
                            let _e219 = (_e216.x - 1i);
                            let _e223 = (_e216.y - 1i);
                            let _e225 = (_e214 + vec2<i32>(0i, 1i));
                            let _e230 = (_e214 + vec2<i32>(1i, 0i));
                            let _e235 = (_e214 + vec2<i32>(1i, 1i));
                            let _e242 = textureLoad(global_4, vec3<i32>(clamp(_e214.x, 0i, _e219), clamp(_e214.y, 0i, _e223), 0i).xy, 0i);
                            let _e245 = textureLoad(global_4, vec3<i32>(clamp(_e225.x, 0i, _e219), clamp(_e225.y, 0i, _e223), 0i).xy, 0i);
                            let _e248 = textureLoad(global_4, vec3<i32>(clamp(_e230.x, 0i, _e219), clamp(_e230.y, 0i, _e223), 0i).xy, 0i);
                            let _e251 = textureLoad(global_4, vec3<i32>(clamp(_e235.x, 0i, _e219), clamp(_e235.y, 0i, _e223), 0i).xy, 0i);
                            let _e253 = (_e195 - vec2<f32>(_e214));
                            let _e271 = mix((mix(_e242, _e248, vec4(_e253.x)) + ((_e245 - _e242) * _e253.y)), (mix(_e251, _e245, vec4((1f - _e253.x))) + ((_e248 - _e251) * (1f - _e253.y))), vec4(step(1f, (_e253.x + _e253.y))));
                            let _e272 = vec4((_e210 == 0u));
                            phi_3923_ = select(_e271, _e206, _e272);
                            phi_3925_ = select(_e208, _e271, _e272);
                            phi_3927_ = (_e210 + 1u);
                        }
                    }
                    if !(_e197) {
                        let _e401 = local_2;
                        phi_6579_ = _e401;
                    } else {
                        let _e280 = local;
                        let _e282 = local_1;
                        phi_6579_ = mix(_e280, _e282, vec4(fract(f32())));
                    }
                    let _e285 = phi_6579_;
                    phi_6594_ = _e285;
                    if ((_e172 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e285.x, _e285.y, _e285.z, select(0f, 1f, ((i32((round((_e285.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e302 = phi_6594_;
                    phi_6595_ = _e302;
                    break;
                }
            }
            let _e304 = phi_6595_;
            let _e308 = global.member[_e70].member;
            let _e312 = global.member[_e70].member_3;
            let _e314 = _e312.xyz;
            let _e317 = fma((_e308.xyz - _e314), _e304.xyz, _e314);
            let _e320 = fma(_e304.w, _e308.w, 0f);
            let _e323 = fma(2.0078433f, step(_e317.x, -0.50392157f), _e317.x);
            let _e329 = fma(2.0078433f, step(_e317.y, -0.50392157f), _e317.y);
            let _e335 = fma(2.0078433f, step(_e317.z, -0.50392157f), _e317.z);
            let _e340 = fma(2.0078433f, step(_e320, -0.50392157f), _e320);
            let _e343 = clamp(fma(-2.0078433f, step(1.5039216f, _e340), _e340), 0f, 1f);
            let _e348 = global.member[_e70].member_5[3i];
            if (_e343 < _e348) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e350 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e323), _e323), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e329), _e329), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e335), _e335), 0f, 1f), _e343);
            let _e355 = vec4<f32>(_e350.x, _e350.y, _e350.z, _e343);
            let _e359 = global_3.member[_e62].member_4;
            phi_11533_ = _e355;
            if (_e359 > 0u) {
                let _e380 = (f32(((_e359 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e355, vec4<f32>((f32(((_e359 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e359 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e359 >> u32(8u)) & 255u)) * 0.003921569f), _e380), vec4(_e380));
            }
            let _e385 = phi_11533_;
            phi_11534_ = _e385;
            phi_11535_ = true;
            break;
        }
    }
    let _e387 = phi_11534_;
    let _e389 = phi_11535_;
    if !(_e389) {
        discard;
    }
    global_11 = _e387;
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
