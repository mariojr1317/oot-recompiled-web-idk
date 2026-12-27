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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e58 = global_8;
    let _e59 = global_9;
    let _e60 = global_11;
    switch i32(0u) {
        default: {
            let _e63 = dpdx(_e59);
            let _e64 = dpdy(_e59);
            let _e68 = global_3.member[_e60].member;
            if (_e58.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e73 = global_3.member[_e60].member_2;
            let _e77 = global_1.member[_e73].member_7;
            let _e81 = global_1.member[_e73].member_8;
            let _e85 = global_1.member[_e73].member_9;
            let _e89 = global_1.member[_e73].member_10;
            let _e90 = global_3.member[_e60].member_2;
            let _e94 = global_2.member[_e90].member;
            let _e98 = global_2.member[_e90].member_1;
            let _e102 = global_2.member[_e90].member_4;
            let _e106 = global_2.member[_e90].member_6;
            switch i32(0u) {
                default: {
                    let _e110 = (_e59 * 1f);
                    let _e112 = (_e110 * vec2<f32>(_e77, _e81));
                    phi_3800_ = _e112;
                    local_2 = _e110;
                    if !(((_e106 & 2u) != 0u)) {
                        phi_3800_ = (round((_e112 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e118 = phi_3800_;
                    phi_3806_ = _e118;
                    if ((_e106 & 32u) != 0u) {
                        phi_3806_ = (_e118 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e123 = phi_3806_;
                    let _e127 = fma(_e123, _e98, ((vec2<f32>(_e85, _e89) * _e94) * vec2<f32>(-0.25f, -0.25f)));
                    let _e129 = ((_e106 & 16u) != 0u);
                    if _e129 {
                        let _e130 = _e102.xy;
                        let _e132 = (_e130 / _e98);
                        let _e135 = textureSampleGrad(global_4, global_6, (_e127 / _e130), (_e63 / _e132), (_e64 / _e132));
                        phi_6595_ = _e135;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e138 = phi_3923_;
                        let _e140 = phi_3925_;
                        let _e142 = phi_3927_;
                        local = _e140;
                        local_1 = _e138;
                        local_5 = _e140;
                        if (_e142 < select(1u, 2u, _e129)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e146 = vec2<i32>(floor(_e127));
                            let _e148 = vec2<i32>(_e102.xy);
                            let _e149 = (vec2<i32>(1i, 1i) * _e148);
                            let _e152 = (((_e146 % _e149) + _e149) % _e149);
                            let _e154 = (_e149 - vec2<i32>(1i, 1i));
                            let _e156 = select((_e154 - _e152), _e152, (_e152 < _e148));
                            let _e160 = ((((_e146 + vec2<i32>(0i, 1i)) % _e149) + _e149) % _e149);
                            let _e163 = select((_e154 - _e160), _e160, (_e160 < _e148));
                            let _e167 = ((((_e146 + vec2<i32>(1i, 0i)) % _e149) + _e149) % _e149);
                            let _e170 = select((_e154 - _e167), _e167, (_e167 < _e148));
                            let _e174 = ((((_e146 + vec2<i32>(1i, 1i)) % _e149) + _e149) % _e149);
                            let _e177 = select((_e154 - _e174), _e174, (_e174 < _e148));
                            let _e182 = textureLoad(global_4, vec3<i32>(_e156.x, _e156.y, 0i).xy, 0i);
                            let _e187 = textureLoad(global_4, vec3<i32>(_e163.x, _e163.y, 0i).xy, 0i);
                            let _e192 = textureLoad(global_4, vec3<i32>(_e170.x, _e170.y, 0i).xy, 0i);
                            let _e197 = textureLoad(global_4, vec3<i32>(_e177.x, _e177.y, 0i).xy, 0i);
                            let _e199 = (_e127 - vec2<f32>(_e146));
                            let _e217 = mix((mix(_e182, _e192, vec4(_e199.x)) + ((_e187 - _e182) * _e199.y)), (mix(_e197, _e187, vec4((1f - _e199.x))) + ((_e192 - _e197) * (1f - _e199.y))), vec4(step(1f, (_e199.x + _e199.y))));
                            let _e218 = vec4((_e142 == 0u));
                            phi_3923_ = select(_e217, _e138, _e218);
                            phi_3925_ = select(_e140, _e217, _e218);
                            phi_3927_ = (_e142 + 1u);
                        }
                    }
                    if !(_e129) {
                        let _e554 = local_5;
                        phi_6579_ = _e554;
                    } else {
                        let _e226 = local;
                        let _e228 = local_1;
                        phi_6579_ = mix(_e226, _e228, vec4(fract(f32())));
                    }
                    let _e231 = phi_6579_;
                    phi_6594_ = _e231;
                    if ((_e106 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e231.x, _e231.y, _e231.z, select(0f, 1f, ((i32((round((_e231.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e248 = phi_6594_;
                    phi_6595_ = _e248;
                    break;
                }
            }
            let _e250 = phi_6595_;
            let _e251 = global_3.member[_e60].member_2;
            let _e252 = (_e251 + 1u);
            let _e256 = global_1.member[_e252].member_7;
            let _e260 = global_1.member[_e252].member_8;
            let _e264 = global_1.member[_e252].member_9;
            let _e268 = global_1.member[_e252].member_10;
            let _e269 = global_3.member[_e60].member_2;
            let _e270 = (_e269 + 1u);
            let _e274 = global_2.member[_e270].member;
            let _e278 = global_2.member[_e270].member_1;
            let _e282 = global_2.member[_e270].member_4;
            let _e286 = global_2.member[_e270].member_6;
            switch i32(0u) {
                default: {
                    let _e292 = local_2;
                    let _e293 = (_e292 * vec2<f32>(_e256, _e260));
                    phi_6695_ = _e293;
                    if !(((_e286 & 2u) != 0u)) {
                        phi_6695_ = (round((_e293 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e299 = phi_6695_;
                    phi_6708_ = _e299;
                    if ((_e286 & 32u) != 0u) {
                        phi_6708_ = (_e299 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e304 = phi_6708_;
                    let _e308 = fma(_e304, _e278, ((vec2<f32>(_e264, _e268) * _e274) * vec2<f32>(-0.25f, -0.25f)));
                    let _e310 = ((_e286 & 16u) != 0u);
                    if _e310 {
                        let _e311 = _e282.xy;
                        let _e313 = (_e311 / _e278);
                        let _e316 = textureSampleGrad(global_5, global_7, (_e308 / _e311), (_e63 / _e313), (_e64 / _e313));
                        phi_9496_ = _e316;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e319 = phi_6824_;
                        let _e321 = phi_6826_;
                        let _e323 = phi_6828_;
                        local_3 = _e321;
                        local_4 = _e319;
                        local_6 = _e321;
                        if (_e323 < select(1u, 2u, _e310)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e327 = vec2<i32>(floor(_e308));
                            let _e329 = vec2<i32>(_e282.xy);
                            let _e330 = (vec2<i32>(1i, 1i) * _e329);
                            let _e333 = (((_e327 % _e330) + _e330) % _e330);
                            let _e335 = (_e330 - vec2<i32>(1i, 1i));
                            let _e337 = select((_e335 - _e333), _e333, (_e333 < _e329));
                            let _e341 = ((((_e327 + vec2<i32>(0i, 1i)) % _e330) + _e330) % _e330);
                            let _e344 = select((_e335 - _e341), _e341, (_e341 < _e329));
                            let _e348 = ((((_e327 + vec2<i32>(1i, 0i)) % _e330) + _e330) % _e330);
                            let _e351 = select((_e335 - _e348), _e348, (_e348 < _e329));
                            let _e355 = ((((_e327 + vec2<i32>(1i, 1i)) % _e330) + _e330) % _e330);
                            let _e358 = select((_e335 - _e355), _e355, (_e355 < _e329));
                            let _e363 = textureLoad(global_5, vec3<i32>(_e337.x, _e337.y, 0i).xy, 0i);
                            let _e368 = textureLoad(global_5, vec3<i32>(_e344.x, _e344.y, 0i).xy, 0i);
                            let _e373 = textureLoad(global_5, vec3<i32>(_e351.x, _e351.y, 0i).xy, 0i);
                            let _e378 = textureLoad(global_5, vec3<i32>(_e358.x, _e358.y, 0i).xy, 0i);
                            let _e380 = (_e308 - vec2<f32>(_e327));
                            let _e398 = mix((mix(_e363, _e373, vec4(_e380.x)) + ((_e368 - _e363) * _e380.y)), (mix(_e378, _e368, vec4((1f - _e380.x))) + ((_e373 - _e378) * (1f - _e380.y))), vec4(step(1f, (_e380.x + _e380.y))));
                            let _e399 = vec4((_e323 == 0u));
                            phi_6824_ = select(_e398, _e319, _e399);
                            phi_6826_ = select(_e321, _e398, _e399);
                            phi_6828_ = (_e323 + 1u);
                        }
                    }
                    if !(_e310) {
                        let _e567 = local_6;
                        phi_9480_ = _e567;
                    } else {
                        let _e407 = local_3;
                        let _e409 = local_4;
                        phi_9480_ = mix(_e407, _e409, vec4(fract(f32())));
                    }
                    let _e412 = phi_9480_;
                    phi_9495_ = _e412;
                    if ((_e286 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e412.x, _e412.y, _e412.z, select(0f, 1f, ((i32((round((_e412.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e429 = phi_9495_;
                    phi_9496_ = _e429;
                    break;
                }
            }
            let _e431 = phi_9496_;
            let _e435 = global.member[_e68].member;
            let _e439 = global.member[_e68].member_3;
            let _e444 = global.member[_e68].member_1[0i];
            let _e446 = _e435.xyz;
            let _e450 = fma((_e431.xyz - _e446), vec3(_e444), _e250.xyz);
            let _e454 = fma((_e431.w - _e250.w), _e444, _e250.w);
            let _e456 = fma(2.0078433f, step(_e454, -0.50392157f), _e454);
            let _e458 = fma(-2.0078433f, step(1.5039216f, _e456), _e456);
            let _e461 = fma(2.0078433f, step(_e450.x, -1.0039216f), _e450.x);
            let _e466 = fma(2.0078433f, step(_e450.y, -1.0039216f), _e450.y);
            let _e471 = fma(2.0078433f, step(_e450.z, -1.0039216f), _e450.z);
            let _e475 = _e439.xyz;
            let _e478 = fma((_e446 - _e475), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e461), _e461), fma(-2.0078433f, step(1.0039216f, _e466), _e466), fma(-2.0078433f, step(1.0039216f, _e471), _e471), _e458).xyz, _e475);
            let _e480 = fma(_e458, _e435.w, 0f);
            let _e483 = fma(2.0078433f, step(_e478.x, -0.50392157f), _e478.x);
            let _e489 = fma(2.0078433f, step(_e478.y, -0.50392157f), _e478.y);
            let _e495 = fma(2.0078433f, step(_e478.z, -0.50392157f), _e478.z);
            let _e500 = fma(2.0078433f, step(_e480, -0.50392157f), _e480);
            let _e503 = clamp(fma(-2.0078433f, step(1.5039216f, _e500), _e500), 0f, 1f);
            let _e504 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e483), _e483), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e489), _e489), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e495), _e495), 0f, 1f), _e503);
            let _e509 = vec4<f32>(_e504.x, _e504.y, _e504.z, _e503);
            let _e513 = global_3.member[_e60].member_4;
            phi_11533_ = _e509;
            if (_e513 > 0u) {
                let _e534 = (f32(((_e513 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e509, vec4<f32>((f32(((_e513 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e513 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e513 >> u32(8u)) & 255u)) * 0.003921569f), _e534), vec4(_e534));
            }
            let _e539 = phi_11533_;
            phi_11534_ = _e539;
            phi_11535_ = true;
            break;
        }
    }
    let _e541 = phi_11534_;
    let _e543 = phi_11535_;
    if !(_e543) {
        discard;
    }
    global_12 = _e541;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e9 = global_12;
    return _e9;
}
