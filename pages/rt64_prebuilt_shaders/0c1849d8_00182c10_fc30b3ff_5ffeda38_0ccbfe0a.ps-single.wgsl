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

    let _e55 = global_6;
    let _e56 = global_7;
    let _e57 = global_9;
    switch i32(0u) {
        default: {
            let _e60 = dpdx(_e56);
            let _e61 = dpdy(_e56);
            let _e65 = global_3.member[_e57].member;
            if (_e55.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e70 = global_3.member[_e57].member_2;
            let _e74 = global_1.member[_e70].member_7;
            let _e78 = global_1.member[_e70].member_8;
            let _e82 = global_1.member[_e70].member_9;
            let _e86 = global_1.member[_e70].member_10;
            let _e87 = global_3.member[_e57].member_2;
            let _e91 = global_2.member[_e87].member;
            let _e95 = global_2.member[_e87].member_1;
            let _e99 = global_2.member[_e87].member_4;
            let _e103 = global_2.member[_e87].member_6;
            switch i32(0u) {
                default: {
                    let _e109 = ((_e56 * 1f) * vec2<f32>(_e74, _e78));
                    phi_3800_ = _e109;
                    if !(((_e103 & 2u) != 0u)) {
                        phi_3800_ = (round((_e109 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e115 = phi_3800_;
                    phi_3806_ = _e115;
                    if ((_e103 & 32u) != 0u) {
                        phi_3806_ = (_e115 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e120 = phi_3806_;
                    let _e124 = fma(_e120, _e95, ((vec2<f32>(_e82, _e86) * _e91) * vec2<f32>(-0.25f, -0.25f)));
                    let _e126 = ((_e103 & 16u) != 0u);
                    if _e126 {
                        let _e127 = _e99.xy;
                        let _e129 = (_e127 / _e95);
                        let _e132 = textureSampleGrad(global_4, global_5, (_e124 / _e127), (_e60 / _e129), (_e61 / _e129));
                        phi_6595_ = _e132;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e135 = phi_3923_;
                        let _e137 = phi_3925_;
                        let _e139 = phi_3927_;
                        local = _e137;
                        local_1 = _e135;
                        local_2 = _e137;
                        if (_e139 < select(1u, 2u, _e126)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e143 = vec2<i32>(floor(_e124));
                            let _e145 = vec2<i32>(_e99.xy);
                            let _e148 = (_e145.x - 1i);
                            let _e152 = (_e145.y - 1i);
                            let _e154 = (_e143 + vec2<i32>(0i, 1i));
                            let _e159 = (_e143 + vec2<i32>(1i, 0i));
                            let _e164 = (_e143 + vec2<i32>(1i, 1i));
                            let _e171 = textureLoad(global_4, vec3<i32>(clamp(_e143.x, 0i, _e148), clamp(_e143.y, 0i, _e152), 0i).xy, 0i);
                            let _e174 = textureLoad(global_4, vec3<i32>(clamp(_e154.x, 0i, _e148), clamp(_e154.y, 0i, _e152), 0i).xy, 0i);
                            let _e177 = textureLoad(global_4, vec3<i32>(clamp(_e159.x, 0i, _e148), clamp(_e159.y, 0i, _e152), 0i).xy, 0i);
                            let _e180 = textureLoad(global_4, vec3<i32>(clamp(_e164.x, 0i, _e148), clamp(_e164.y, 0i, _e152), 0i).xy, 0i);
                            let _e182 = (_e124 - vec2<f32>(_e143));
                            let _e200 = mix((mix(_e171, _e177, vec4(_e182.x)) + ((_e174 - _e171) * _e182.y)), (mix(_e180, _e174, vec4((1f - _e182.x))) + ((_e177 - _e180) * (1f - _e182.y))), vec4(step(1f, (_e182.x + _e182.y))));
                            let _e201 = vec4((_e139 == 0u));
                            phi_3923_ = select(_e200, _e135, _e201);
                            phi_3925_ = select(_e137, _e200, _e201);
                            phi_3927_ = (_e139 + 1u);
                        }
                    }
                    if !(_e126) {
                        let _e348 = local_2;
                        phi_6579_ = _e348;
                    } else {
                        let _e209 = local;
                        let _e211 = local_1;
                        phi_6579_ = mix(_e209, _e211, vec4(fract(f32())));
                    }
                    let _e214 = phi_6579_;
                    phi_6594_ = _e214;
                    if ((_e103 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e214.x, _e214.y, _e214.z, select(0f, 1f, ((i32((round((_e214.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e231 = phi_6594_;
                    phi_6595_ = _e231;
                    break;
                }
            }
            let _e233 = phi_6595_;
            let _e237 = global.member[_e65].member;
            let _e241 = global.member[_e65].member_3;
            let _e243 = _e241.xyz;
            let _e246 = fma((_e237.xyz - _e243), _e233.xyz, _e243);
            let _e251 = fma((_e237.w - _e241.w), _e233.w, _e241.w);
            let _e253 = fma(2.0078433f, step(_e251, -0.50392157f), _e251);
            let _e255 = fma(-2.0078433f, step(1.5039216f, _e253), _e253);
            let _e258 = fma(2.0078433f, step(_e246.x, -0.50392157f), _e246.x);
            let _e263 = fma(2.0078433f, step(_e246.y, -0.50392157f), _e246.y);
            let _e268 = fma(2.0078433f, step(_e246.z, -0.50392157f), _e246.z);
            let _e273 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e258), _e258), fma(-2.0078433f, step(1.5039216f, _e263), _e263), fma(-2.0078433f, step(1.5039216f, _e268), _e268), _e255).xyz);
            let _e274 = fma(0f, 0f, _e255);
            let _e277 = fma(2.0078433f, step(_e273.x, -0.50392157f), _e273.x);
            let _e283 = fma(2.0078433f, step(_e273.y, -0.50392157f), _e273.y);
            let _e289 = fma(2.0078433f, step(_e273.z, -0.50392157f), _e273.z);
            let _e294 = fma(2.0078433f, step(_e274, -0.50392157f), _e274);
            let _e297 = clamp(fma(-2.0078433f, step(1.5039216f, _e294), _e294), 0f, 1f);
            let _e298 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e277), _e277), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e283), _e283), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e289), _e289), 0f, 1f), _e297);
            let _e303 = vec4<f32>(_e298.x, _e298.y, _e298.z, _e297);
            let _e307 = global_3.member[_e57].member_4;
            phi_11533_ = _e303;
            if (_e307 > 0u) {
                let _e328 = (f32(((_e307 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e303, vec4<f32>((f32(((_e307 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e307 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e307 >> u32(8u)) & 255u)) * 0.003921569f), _e328), vec4(_e328));
            }
            let _e333 = phi_11533_;
            phi_11534_ = _e333;
            phi_11535_ = true;
            break;
        }
    }
    let _e335 = phi_11534_;
    let _e337 = phi_11535_;
    if !(_e337) {
        discard;
    }
    global_10 = _e335;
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
