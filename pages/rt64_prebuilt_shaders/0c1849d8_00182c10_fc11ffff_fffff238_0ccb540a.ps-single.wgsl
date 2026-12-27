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

    let _e54 = global_6;
    let _e55 = global_7;
    let _e56 = global_9;
    switch i32(0u) {
        default: {
            let _e59 = dpdx(_e55);
            let _e60 = dpdy(_e55);
            let _e64 = global_3.member[_e56].member;
            if (_e54.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e69 = global_3.member[_e56].member_2;
            let _e73 = global_1.member[_e69].member_7;
            let _e77 = global_1.member[_e69].member_8;
            let _e81 = global_1.member[_e69].member_9;
            let _e85 = global_1.member[_e69].member_10;
            let _e86 = global_3.member[_e56].member_2;
            let _e90 = global_2.member[_e86].member;
            let _e94 = global_2.member[_e86].member_1;
            let _e98 = global_2.member[_e86].member_4;
            let _e102 = global_2.member[_e86].member_6;
            switch i32(0u) {
                default: {
                    let _e108 = ((_e55 * 1f) * vec2<f32>(_e73, _e77));
                    phi_3800_ = _e108;
                    if !(((_e102 & 2u) != 0u)) {
                        phi_3800_ = (round((_e108 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e114 = phi_3800_;
                    phi_3806_ = _e114;
                    if ((_e102 & 32u) != 0u) {
                        phi_3806_ = (_e114 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e119 = phi_3806_;
                    let _e123 = fma(_e119, _e94, ((vec2<f32>(_e81, _e85) * _e90) * vec2<f32>(-0.25f, -0.25f)));
                    let _e125 = ((_e102 & 16u) != 0u);
                    if _e125 {
                        let _e126 = _e98.xy;
                        let _e128 = (_e126 / _e94);
                        let _e131 = textureSampleGrad(global_4, global_5, (_e123 / _e126), (_e59 / _e128), (_e60 / _e128));
                        phi_6595_ = _e131;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e134 = phi_3923_;
                        let _e136 = phi_3925_;
                        let _e138 = phi_3927_;
                        local = _e136;
                        local_1 = _e134;
                        local_2 = _e136;
                        if (_e138 < select(1u, 2u, _e125)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e142 = vec2<i32>(floor(_e123));
                            let _e144 = vec2<i32>(_e98.xy);
                            let _e147 = (_e144.x - 1i);
                            let _e151 = (_e144.y - 1i);
                            let _e153 = (_e142 + vec2<i32>(0i, 1i));
                            let _e158 = (_e142 + vec2<i32>(1i, 0i));
                            let _e163 = (_e142 + vec2<i32>(1i, 1i));
                            let _e170 = textureLoad(global_4, vec3<i32>(clamp(_e142.x, 0i, _e147), clamp(_e142.y, 0i, _e151), 0i).xy, 0i);
                            let _e173 = textureLoad(global_4, vec3<i32>(clamp(_e153.x, 0i, _e147), clamp(_e153.y, 0i, _e151), 0i).xy, 0i);
                            let _e176 = textureLoad(global_4, vec3<i32>(clamp(_e158.x, 0i, _e147), clamp(_e158.y, 0i, _e151), 0i).xy, 0i);
                            let _e179 = textureLoad(global_4, vec3<i32>(clamp(_e163.x, 0i, _e147), clamp(_e163.y, 0i, _e151), 0i).xy, 0i);
                            let _e181 = (_e123 - vec2<f32>(_e142));
                            let _e199 = mix((mix(_e170, _e176, vec4(_e181.x)) + ((_e173 - _e170) * _e181.y)), (mix(_e179, _e173, vec4((1f - _e181.x))) + ((_e176 - _e179) * (1f - _e181.y))), vec4(step(1f, (_e181.x + _e181.y))));
                            let _e200 = vec4((_e138 == 0u));
                            phi_3923_ = select(_e199, _e134, _e200);
                            phi_3925_ = select(_e136, _e199, _e200);
                            phi_3927_ = (_e138 + 1u);
                        }
                    }
                    if !(_e125) {
                        let _e338 = local_2;
                        phi_6579_ = _e338;
                    } else {
                        let _e208 = local;
                        let _e210 = local_1;
                        phi_6579_ = mix(_e208, _e210, vec4(fract(f32())));
                    }
                    let _e213 = phi_6579_;
                    phi_6594_ = _e213;
                    if ((_e102 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e213.x, _e213.y, _e213.z, select(0f, 1f, ((i32((round((_e213.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e230 = phi_6594_;
                    phi_6595_ = _e230;
                    break;
                }
            }
            let _e232 = phi_6595_;
            let _e236 = global.member[_e64].member;
            let _e239 = fma(_e232.xyz, _e236.xyz, vec3<f32>(0f, 0f, 0f));
            let _e241 = fma(0f, 0f, _e232.w);
            let _e243 = fma(2.0078433f, step(_e241, -0.50392157f), _e241);
            let _e245 = fma(-2.0078433f, step(1.5039216f, _e243), _e243);
            let _e248 = fma(2.0078433f, step(_e239.x, -0.50392157f), _e239.x);
            let _e253 = fma(2.0078433f, step(_e239.y, -0.50392157f), _e239.y);
            let _e258 = fma(2.0078433f, step(_e239.z, -0.50392157f), _e239.z);
            let _e263 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e248), _e248), fma(-2.0078433f, step(1.5039216f, _e253), _e253), fma(-2.0078433f, step(1.5039216f, _e258), _e258), _e245).xyz);
            let _e264 = fma(0f, 0f, _e245);
            let _e267 = fma(2.0078433f, step(_e263.x, -0.50392157f), _e263.x);
            let _e273 = fma(2.0078433f, step(_e263.y, -0.50392157f), _e263.y);
            let _e279 = fma(2.0078433f, step(_e263.z, -0.50392157f), _e263.z);
            let _e284 = fma(2.0078433f, step(_e264, -0.50392157f), _e264);
            let _e287 = clamp(fma(-2.0078433f, step(1.5039216f, _e284), _e284), 0f, 1f);
            let _e288 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e267), _e267), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e273), _e273), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e279), _e279), 0f, 1f), _e287);
            let _e293 = vec4<f32>(_e288.x, _e288.y, _e288.z, _e287);
            let _e297 = global_3.member[_e56].member_4;
            phi_11533_ = _e293;
            if (_e297 > 0u) {
                let _e318 = (f32(((_e297 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e293, vec4<f32>((f32(((_e297 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e297 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e297 >> u32(8u)) & 255u)) * 0.003921569f), _e318), vec4(_e318));
            }
            let _e323 = phi_11533_;
            phi_11534_ = _e323;
            phi_11535_ = true;
            break;
        }
    }
    let _e325 = phi_11534_;
    let _e327 = phi_11535_;
    if !(_e327) {
        discard;
    }
    global_10 = _e325;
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
