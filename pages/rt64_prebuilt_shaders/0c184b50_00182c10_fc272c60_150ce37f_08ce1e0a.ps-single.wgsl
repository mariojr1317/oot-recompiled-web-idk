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
                            let _e151 = (_e148.x - 1i);
                            let _e155 = (_e148.y - 1i);
                            let _e157 = (_e146 + vec2<i32>(0i, 1i));
                            let _e162 = (_e146 + vec2<i32>(1i, 0i));
                            let _e167 = (_e146 + vec2<i32>(1i, 1i));
                            let _e174 = textureLoad(global_4, vec3<i32>(clamp(_e146.x, 0i, _e151), clamp(_e146.y, 0i, _e155), 0i).xy, 0i);
                            let _e177 = textureLoad(global_4, vec3<i32>(clamp(_e157.x, 0i, _e151), clamp(_e157.y, 0i, _e155), 0i).xy, 0i);
                            let _e180 = textureLoad(global_4, vec3<i32>(clamp(_e162.x, 0i, _e151), clamp(_e162.y, 0i, _e155), 0i).xy, 0i);
                            let _e183 = textureLoad(global_4, vec3<i32>(clamp(_e167.x, 0i, _e151), clamp(_e167.y, 0i, _e155), 0i).xy, 0i);
                            let _e185 = (_e127 - vec2<f32>(_e146));
                            let _e203 = mix((mix(_e174, _e180, vec4(_e185.x)) + ((_e177 - _e174) * _e185.y)), (mix(_e183, _e177, vec4((1f - _e185.x))) + ((_e180 - _e183) * (1f - _e185.y))), vec4(step(1f, (_e185.x + _e185.y))));
                            let _e204 = vec4((_e142 == 0u));
                            phi_3923_ = select(_e203, _e138, _e204);
                            phi_3925_ = select(_e140, _e203, _e204);
                            phi_3927_ = (_e142 + 1u);
                        }
                    }
                    if !(_e129) {
                        let _e540 = local_5;
                        phi_6579_ = _e540;
                    } else {
                        let _e212 = local;
                        let _e214 = local_1;
                        phi_6579_ = mix(_e212, _e214, vec4(fract(f32())));
                    }
                    let _e217 = phi_6579_;
                    phi_6594_ = _e217;
                    if ((_e106 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e217.x, _e217.y, _e217.z, select(0f, 1f, ((i32((round((_e217.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e234 = phi_6594_;
                    phi_6595_ = _e234;
                    break;
                }
            }
            let _e236 = phi_6595_;
            let _e237 = global_3.member[_e60].member_2;
            let _e238 = (_e237 + 1u);
            let _e242 = global_1.member[_e238].member_7;
            let _e246 = global_1.member[_e238].member_8;
            let _e250 = global_1.member[_e238].member_9;
            let _e254 = global_1.member[_e238].member_10;
            let _e255 = global_3.member[_e60].member_2;
            let _e256 = (_e255 + 1u);
            let _e260 = global_2.member[_e256].member;
            let _e264 = global_2.member[_e256].member_1;
            let _e268 = global_2.member[_e256].member_4;
            let _e272 = global_2.member[_e256].member_6;
            switch i32(0u) {
                default: {
                    let _e278 = local_2;
                    let _e279 = (_e278 * vec2<f32>(_e242, _e246));
                    phi_6695_ = _e279;
                    if !(((_e272 & 2u) != 0u)) {
                        phi_6695_ = (round((_e279 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e285 = phi_6695_;
                    phi_6708_ = _e285;
                    if ((_e272 & 32u) != 0u) {
                        phi_6708_ = (_e285 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e290 = phi_6708_;
                    let _e294 = fma(_e290, _e264, ((vec2<f32>(_e250, _e254) * _e260) * vec2<f32>(-0.25f, -0.25f)));
                    let _e296 = ((_e272 & 16u) != 0u);
                    if _e296 {
                        let _e297 = _e268.xy;
                        let _e299 = (_e297 / _e264);
                        let _e302 = textureSampleGrad(global_5, global_7, (_e294 / _e297), (_e63 / _e299), (_e64 / _e299));
                        phi_9496_ = _e302;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e305 = phi_6824_;
                        let _e307 = phi_6826_;
                        let _e309 = phi_6828_;
                        local_3 = _e307;
                        local_4 = _e305;
                        local_6 = _e307;
                        if (_e309 < select(1u, 2u, _e296)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e313 = vec2<i32>(floor(_e294));
                            let _e315 = vec2<i32>(_e268.xy);
                            let _e316 = (vec2<i32>(1i, 1i) * _e315);
                            let _e319 = (((_e313 % _e316) + _e316) % _e316);
                            let _e321 = (_e316 - vec2<i32>(1i, 1i));
                            let _e323 = select((_e321 - _e319), _e319, (_e319 < _e315));
                            let _e327 = ((((_e313 + vec2<i32>(0i, 1i)) % _e316) + _e316) % _e316);
                            let _e330 = select((_e321 - _e327), _e327, (_e327 < _e315));
                            let _e334 = ((((_e313 + vec2<i32>(1i, 0i)) % _e316) + _e316) % _e316);
                            let _e337 = select((_e321 - _e334), _e334, (_e334 < _e315));
                            let _e341 = ((((_e313 + vec2<i32>(1i, 1i)) % _e316) + _e316) % _e316);
                            let _e344 = select((_e321 - _e341), _e341, (_e341 < _e315));
                            let _e349 = textureLoad(global_5, vec3<i32>(_e323.x, _e323.y, 0i).xy, 0i);
                            let _e354 = textureLoad(global_5, vec3<i32>(_e330.x, _e330.y, 0i).xy, 0i);
                            let _e359 = textureLoad(global_5, vec3<i32>(_e337.x, _e337.y, 0i).xy, 0i);
                            let _e364 = textureLoad(global_5, vec3<i32>(_e344.x, _e344.y, 0i).xy, 0i);
                            let _e366 = (_e294 - vec2<f32>(_e313));
                            let _e384 = mix((mix(_e349, _e359, vec4(_e366.x)) + ((_e354 - _e349) * _e366.y)), (mix(_e364, _e354, vec4((1f - _e366.x))) + ((_e359 - _e364) * (1f - _e366.y))), vec4(step(1f, (_e366.x + _e366.y))));
                            let _e385 = vec4((_e309 == 0u));
                            phi_6824_ = select(_e384, _e305, _e385);
                            phi_6826_ = select(_e307, _e384, _e385);
                            phi_6828_ = (_e309 + 1u);
                        }
                    }
                    if !(_e296) {
                        let _e553 = local_6;
                        phi_9480_ = _e553;
                    } else {
                        let _e393 = local_3;
                        let _e395 = local_4;
                        phi_9480_ = mix(_e393, _e395, vec4(fract(f32())));
                    }
                    let _e398 = phi_9480_;
                    phi_9495_ = _e398;
                    if ((_e272 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e398.x, _e398.y, _e398.z, select(0f, 1f, ((i32((round((_e398.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e415 = phi_9495_;
                    phi_9496_ = _e415;
                    break;
                }
            }
            let _e417 = phi_9496_;
            let _e421 = global.member[_e68].member;
            let _e425 = global.member[_e68].member_3;
            let _e430 = global.member[_e68].member_1[0i];
            let _e432 = _e236.xyz;
            let _e435 = fma((_e417.xyz - _e432), vec3(_e430), _e432);
            let _e439 = fma((_e417.w - 1f), _e430, _e236.w);
            let _e441 = fma(2.0078433f, step(_e439, -0.50392157f), _e439);
            let _e443 = fma(-2.0078433f, step(1.5039216f, _e441), _e441);
            let _e446 = fma(2.0078433f, step(_e435.x, -1.0039216f), _e435.x);
            let _e451 = fma(2.0078433f, step(_e435.y, -1.0039216f), _e435.y);
            let _e456 = fma(2.0078433f, step(_e435.z, -1.0039216f), _e435.z);
            let _e461 = _e425.xyz;
            let _e464 = fma((_e421.xyz - _e461), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e446), _e446), fma(-2.0078433f, step(1.0039216f, _e451), _e451), fma(-2.0078433f, step(1.0039216f, _e456), _e456), _e443).xyz, _e461);
            let _e466 = fma(_e443, _e421.w, 0f);
            let _e469 = fma(2.0078433f, step(_e464.x, -0.50392157f), _e464.x);
            let _e475 = fma(2.0078433f, step(_e464.y, -0.50392157f), _e464.y);
            let _e481 = fma(2.0078433f, step(_e464.z, -0.50392157f), _e464.z);
            let _e486 = fma(2.0078433f, step(_e466, -0.50392157f), _e466);
            let _e489 = clamp(fma(-2.0078433f, step(1.5039216f, _e486), _e486), 0f, 1f);
            let _e490 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e469), _e469), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e475), _e475), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e481), _e481), 0f, 1f), _e489);
            let _e495 = vec4<f32>(_e490.x, _e490.y, _e490.z, _e489);
            let _e499 = global_3.member[_e60].member_4;
            phi_11533_ = _e495;
            if (_e499 > 0u) {
                let _e520 = (f32(((_e499 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e495, vec4<f32>((f32(((_e499 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e499 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e499 >> u32(8u)) & 255u)) * 0.003921569f), _e520), vec4(_e520));
            }
            let _e525 = phi_11533_;
            phi_11534_ = _e525;
            phi_11535_ = true;
            break;
        }
    }
    let _e527 = phi_11534_;
    let _e529 = phi_11535_;
    if !(_e529) {
        discard;
    }
    global_12 = _e527;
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
