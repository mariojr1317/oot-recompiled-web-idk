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
                            let _e146 = (vec2<i32>(1i, 1i) * _e145);
                            let _e149 = (((_e143 % _e146) + _e146) % _e146);
                            let _e151 = (_e146 - vec2<i32>(1i, 1i));
                            let _e153 = select((_e151 - _e149), _e149, (_e149 < _e145));
                            let _e157 = ((((_e143 + vec2<i32>(0i, 1i)) % _e146) + _e146) % _e146);
                            let _e160 = select((_e151 - _e157), _e157, (_e157 < _e145));
                            let _e164 = ((((_e143 + vec2<i32>(1i, 0i)) % _e146) + _e146) % _e146);
                            let _e167 = select((_e151 - _e164), _e164, (_e164 < _e145));
                            let _e171 = ((((_e143 + vec2<i32>(1i, 1i)) % _e146) + _e146) % _e146);
                            let _e174 = select((_e151 - _e171), _e171, (_e171 < _e145));
                            let _e179 = textureLoad(global_4, vec3<i32>(_e153.x, _e153.y, 0i).xy, 0i);
                            let _e184 = textureLoad(global_4, vec3<i32>(_e160.x, _e160.y, 0i).xy, 0i);
                            let _e189 = textureLoad(global_4, vec3<i32>(_e167.x, _e167.y, 0i).xy, 0i);
                            let _e194 = textureLoad(global_4, vec3<i32>(_e174.x, _e174.y, 0i).xy, 0i);
                            let _e196 = (_e124 - vec2<f32>(_e143));
                            let _e214 = mix((mix(_e179, _e189, vec4(_e196.x)) + ((_e184 - _e179) * _e196.y)), (mix(_e194, _e184, vec4((1f - _e196.x))) + ((_e189 - _e194) * (1f - _e196.y))), vec4(step(1f, (_e196.x + _e196.y))));
                            let _e215 = vec4((_e139 == 0u));
                            phi_3923_ = select(_e214, _e135, _e215);
                            phi_3925_ = select(_e137, _e214, _e215);
                            phi_3927_ = (_e139 + 1u);
                        }
                    }
                    if !(_e126) {
                        let _e360 = local_2;
                        phi_6579_ = _e360;
                    } else {
                        let _e223 = local;
                        let _e225 = local_1;
                        phi_6579_ = mix(_e223, _e225, vec4(fract(f32())));
                    }
                    let _e228 = phi_6579_;
                    phi_6594_ = _e228;
                    if ((_e103 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e228.x, _e228.y, _e228.z, select(0f, 1f, ((i32((round((_e228.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e245 = phi_6594_;
                    phi_6595_ = _e245;
                    break;
                }
            }
            let _e247 = phi_6595_;
            let _e251 = global.member[_e65].member;
            let _e255 = global.member[_e65].member_3;
            let _e257 = _e255.xyz;
            let _e260 = fma((_e251.xyz - _e257), _e247.xyz, _e257);
            let _e263 = fma(_e251.w, _e247.w, 0f);
            let _e265 = fma(2.0078433f, step(_e263, -0.50392157f), _e263);
            let _e267 = fma(-2.0078433f, step(1.5039216f, _e265), _e265);
            let _e270 = fma(2.0078433f, step(_e260.x, -0.50392157f), _e260.x);
            let _e275 = fma(2.0078433f, step(_e260.y, -0.50392157f), _e260.y);
            let _e280 = fma(2.0078433f, step(_e260.z, -0.50392157f), _e260.z);
            let _e285 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e270), _e270), fma(-2.0078433f, step(1.5039216f, _e275), _e275), fma(-2.0078433f, step(1.5039216f, _e280), _e280), _e267).xyz);
            let _e286 = fma(0f, 0f, _e267);
            let _e289 = fma(2.0078433f, step(_e285.x, -0.50392157f), _e285.x);
            let _e295 = fma(2.0078433f, step(_e285.y, -0.50392157f), _e285.y);
            let _e301 = fma(2.0078433f, step(_e285.z, -0.50392157f), _e285.z);
            let _e306 = fma(2.0078433f, step(_e286, -0.50392157f), _e286);
            let _e309 = clamp(fma(-2.0078433f, step(1.5039216f, _e306), _e306), 0f, 1f);
            let _e310 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e289), _e289), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e295), _e295), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e301), _e301), 0f, 1f), _e309);
            let _e315 = vec4<f32>(_e310.x, _e310.y, _e310.z, _e309);
            let _e319 = global_3.member[_e57].member_4;
            phi_11533_ = _e315;
            if (_e319 > 0u) {
                let _e340 = (f32(((_e319 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e315, vec4<f32>((f32(((_e319 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e319 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e319 >> u32(8u)) & 255u)) * 0.003921569f), _e340), vec4(_e340));
            }
            let _e345 = phi_11533_;
            phi_11534_ = _e345;
            phi_11535_ = true;
            break;
        }
    }
    let _e347 = phi_11534_;
    let _e349 = phi_11535_;
    if !(_e349) {
        discard;
    }
    global_10 = _e347;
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
