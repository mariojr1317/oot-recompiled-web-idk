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
                        let _e522 = local_5;
                        phi_6579_ = _e522;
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
                            let _e318 = (_e315.x - 1i);
                            let _e322 = (_e315.y - 1i);
                            let _e324 = (_e313 + vec2<i32>(0i, 1i));
                            let _e329 = (_e313 + vec2<i32>(1i, 0i));
                            let _e334 = (_e313 + vec2<i32>(1i, 1i));
                            let _e341 = textureLoad(global_5, vec3<i32>(clamp(_e313.x, 0i, _e318), clamp(_e313.y, 0i, _e322), 0i).xy, 0i);
                            let _e344 = textureLoad(global_5, vec3<i32>(clamp(_e324.x, 0i, _e318), clamp(_e324.y, 0i, _e322), 0i).xy, 0i);
                            let _e347 = textureLoad(global_5, vec3<i32>(clamp(_e329.x, 0i, _e318), clamp(_e329.y, 0i, _e322), 0i).xy, 0i);
                            let _e350 = textureLoad(global_5, vec3<i32>(clamp(_e334.x, 0i, _e318), clamp(_e334.y, 0i, _e322), 0i).xy, 0i);
                            let _e352 = (_e294 - vec2<f32>(_e313));
                            let _e370 = mix((mix(_e341, _e347, vec4(_e352.x)) + ((_e344 - _e341) * _e352.y)), (mix(_e350, _e344, vec4((1f - _e352.x))) + ((_e347 - _e350) * (1f - _e352.y))), vec4(step(1f, (_e352.x + _e352.y))));
                            let _e371 = vec4((_e309 == 0u));
                            phi_6824_ = select(_e370, _e305, _e371);
                            phi_6826_ = select(_e307, _e370, _e371);
                            phi_6828_ = (_e309 + 1u);
                        }
                    }
                    if !(_e296) {
                        let _e535 = local_6;
                        phi_9480_ = _e535;
                    } else {
                        let _e379 = local_3;
                        let _e381 = local_4;
                        phi_9480_ = mix(_e379, _e381, vec4(fract(f32())));
                    }
                    let _e384 = phi_9480_;
                    phi_9495_ = _e384;
                    if ((_e272 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e384.x, _e384.y, _e384.z, select(0f, 1f, ((i32((round((_e384.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e401 = phi_9495_;
                    phi_9496_ = _e401;
                    break;
                }
            }
            let _e403 = phi_9496_;
            let _e407 = global.member[_e68].member;
            let _e411 = global.member[_e68].member_3;
            let _e413 = _e236.xyz;
            let _e417 = fma((_e403.xyz - _e413), vec3(_e411.w), _e413);
            let _e421 = fma((_e403.w - _e236.w), _e411.w, _e236.w);
            let _e423 = fma(2.0078433f, step(_e421, -0.50392157f), _e421);
            let _e425 = fma(-2.0078433f, step(1.5039216f, _e423), _e423);
            let _e428 = fma(2.0078433f, step(_e417.x, -1.0039216f), _e417.x);
            let _e433 = fma(2.0078433f, step(_e417.y, -1.0039216f), _e417.y);
            let _e438 = fma(2.0078433f, step(_e417.z, -1.0039216f), _e417.z);
            let _e443 = _e411.xyz;
            let _e446 = fma((_e407.xyz - _e443), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e428), _e428), fma(-2.0078433f, step(1.0039216f, _e433), _e433), fma(-2.0078433f, step(1.0039216f, _e438), _e438), _e425).xyz, _e443);
            let _e448 = fma(_e425, _e407.w, 0f);
            let _e451 = fma(2.0078433f, step(_e446.x, -0.50392157f), _e446.x);
            let _e457 = fma(2.0078433f, step(_e446.y, -0.50392157f), _e446.y);
            let _e463 = fma(2.0078433f, step(_e446.z, -0.50392157f), _e446.z);
            let _e468 = fma(2.0078433f, step(_e448, -0.50392157f), _e448);
            let _e471 = clamp(fma(-2.0078433f, step(1.5039216f, _e468), _e468), 0f, 1f);
            let _e472 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e451), _e451), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e457), _e457), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e463), _e463), 0f, 1f), _e471);
            let _e477 = vec4<f32>(_e472.x, _e472.y, _e472.z, _e471);
            let _e481 = global_3.member[_e60].member_4;
            phi_11533_ = _e477;
            if (_e481 > 0u) {
                let _e502 = (f32(((_e481 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e477, vec4<f32>((f32(((_e481 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e481 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e481 >> u32(8u)) & 255u)) * 0.003921569f), _e502), vec4(_e502));
            }
            let _e507 = phi_11533_;
            phi_11534_ = _e507;
            phi_11535_ = true;
            break;
        }
    }
    let _e509 = phi_11534_;
    let _e511 = phi_11535_;
    if !(_e511) {
        discard;
    }
    global_12 = _e509;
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
