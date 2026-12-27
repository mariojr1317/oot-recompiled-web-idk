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
var<private> global_13: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e61 = global_8;
    let _e62 = global_9;
    let _e63 = global_11;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e62);
            let _e67 = dpdy(_e62);
            let _e71 = global_3.member[_e63].member;
            if (_e61.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e76 = global_3.member[_e63].member_2;
            let _e80 = global_1.member[_e76].member_7;
            let _e84 = global_1.member[_e76].member_8;
            let _e88 = global_1.member[_e76].member_9;
            let _e92 = global_1.member[_e76].member_10;
            let _e93 = global_3.member[_e63].member_2;
            let _e97 = global_2.member[_e93].member;
            let _e101 = global_2.member[_e93].member_1;
            let _e105 = global_2.member[_e93].member_4;
            let _e109 = global_2.member[_e93].member_6;
            switch i32(0u) {
                default: {
                    let _e113 = (_e62 * 1f);
                    let _e115 = (_e113 * vec2<f32>(_e80, _e84));
                    phi_3800_ = _e115;
                    local_2 = _e113;
                    if !(((_e109 & 2u) != 0u)) {
                        phi_3800_ = (round((_e115 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e121 = phi_3800_;
                    phi_3806_ = _e121;
                    if ((_e109 & 32u) != 0u) {
                        phi_3806_ = (_e121 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e126 = phi_3806_;
                    let _e130 = fma(_e126, _e101, ((vec2<f32>(_e88, _e92) * _e97) * vec2<f32>(-0.25f, -0.25f)));
                    let _e132 = ((_e109 & 16u) != 0u);
                    if _e132 {
                        let _e133 = _e105.xy;
                        let _e135 = (_e133 / _e101);
                        let _e138 = textureSampleGrad(global_4, global_6, (_e130 / _e133), (_e66 / _e135), (_e67 / _e135));
                        phi_6595_ = _e138;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e141 = phi_3923_;
                        let _e143 = phi_3925_;
                        let _e145 = phi_3927_;
                        local = _e143;
                        local_1 = _e141;
                        local_5 = _e143;
                        if (_e145 < select(1u, 2u, _e132)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e149 = vec2<i32>(floor(_e130));
                            let _e151 = vec2<i32>(_e105.xy);
                            let _e152 = (vec2<i32>(1i, 1i) * _e151);
                            let _e155 = (((_e149 % _e152) + _e152) % _e152);
                            let _e157 = (_e152 - vec2<i32>(1i, 1i));
                            let _e163 = (_e151.y - 1i);
                            let _e165 = (_e149 + vec2<i32>(0i, 1i));
                            let _e168 = (((_e165 % _e152) + _e152) % _e152);
                            let _e175 = (_e149 + vec2<i32>(1i, 0i));
                            let _e178 = (((_e175 % _e152) + _e152) % _e152);
                            let _e185 = (_e149 + vec2<i32>(1i, 1i));
                            let _e188 = (((_e185 % _e152) + _e152) % _e152);
                            let _e197 = textureLoad(global_4, vec3<i32>(select((_e157 - _e155), _e155, (_e155 < _e151)).x, clamp(_e149.y, 0i, _e163), 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(select((_e157 - _e168), _e168, (_e168 < _e151)).x, clamp(_e165.y, 0i, _e163), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(select((_e157 - _e178), _e178, (_e178 < _e151)).x, clamp(_e175.y, 0i, _e163), 0i).xy, 0i);
                            let _e206 = textureLoad(global_4, vec3<i32>(select((_e157 - _e188), _e188, (_e188 < _e151)).x, clamp(_e185.y, 0i, _e163), 0i).xy, 0i);
                            let _e208 = (_e130 - vec2<f32>(_e149));
                            let _e226 = mix((mix(_e197, _e203, vec4(_e208.x)) + ((_e200 - _e197) * _e208.y)), (mix(_e206, _e200, vec4((1f - _e208.x))) + ((_e203 - _e206) * (1f - _e208.y))), vec4(step(1f, (_e208.x + _e208.y))));
                            let _e227 = vec4((_e145 == 0u));
                            phi_3923_ = select(_e226, _e141, _e227);
                            phi_3925_ = select(_e143, _e226, _e227);
                            phi_3927_ = (_e145 + 1u);
                        }
                    }
                    if !(_e132) {
                        let _e572 = local_5;
                        phi_6579_ = _e572;
                    } else {
                        let _e235 = local;
                        let _e237 = local_1;
                        phi_6579_ = mix(_e235, _e237, vec4(fract(f32())));
                    }
                    let _e240 = phi_6579_;
                    phi_6594_ = _e240;
                    if ((_e109 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e240.x, _e240.y, _e240.z, select(0f, 1f, ((i32((round((_e240.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e257 = phi_6594_;
                    phi_6595_ = _e257;
                    break;
                }
            }
            let _e259 = phi_6595_;
            let _e260 = global_3.member[_e63].member_2;
            let _e261 = (_e260 + 1u);
            let _e265 = global_1.member[_e261].member_7;
            let _e269 = global_1.member[_e261].member_8;
            let _e273 = global_1.member[_e261].member_9;
            let _e277 = global_1.member[_e261].member_10;
            let _e278 = global_3.member[_e63].member_2;
            let _e279 = (_e278 + 1u);
            let _e283 = global_2.member[_e279].member;
            let _e287 = global_2.member[_e279].member_1;
            let _e291 = global_2.member[_e279].member_4;
            let _e295 = global_2.member[_e279].member_6;
            switch i32(0u) {
                default: {
                    let _e301 = local_2;
                    let _e302 = (_e301 * vec2<f32>(_e265, _e269));
                    phi_6695_ = _e302;
                    if !(((_e295 & 2u) != 0u)) {
                        phi_6695_ = (round((_e302 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e308 = phi_6695_;
                    phi_6708_ = _e308;
                    if ((_e295 & 32u) != 0u) {
                        phi_6708_ = (_e308 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e313 = phi_6708_;
                    let _e317 = fma(_e313, _e287, ((vec2<f32>(_e273, _e277) * _e283) * vec2<f32>(-0.25f, -0.25f)));
                    let _e319 = ((_e295 & 16u) != 0u);
                    if _e319 {
                        let _e320 = _e291.xy;
                        let _e322 = (_e320 / _e287);
                        let _e325 = textureSampleGrad(global_5, global_7, (_e317 / _e320), (_e66 / _e322), (_e67 / _e322));
                        phi_9496_ = _e325;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e328 = phi_6824_;
                        let _e330 = phi_6826_;
                        let _e332 = phi_6828_;
                        local_3 = _e330;
                        local_4 = _e328;
                        local_6 = _e330;
                        if (_e332 < select(1u, 2u, _e319)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e336 = vec2<i32>(floor(_e317));
                            let _e338 = vec2<i32>(_e291.xy);
                            let _e339 = (vec2<i32>(1i, 1i) * _e338);
                            let _e342 = (((_e336 % _e339) + _e339) % _e339);
                            let _e344 = (_e339 - vec2<i32>(1i, 1i));
                            let _e350 = (_e338.y - 1i);
                            let _e352 = (_e336 + vec2<i32>(0i, 1i));
                            let _e355 = (((_e352 % _e339) + _e339) % _e339);
                            let _e362 = (_e336 + vec2<i32>(1i, 0i));
                            let _e365 = (((_e362 % _e339) + _e339) % _e339);
                            let _e372 = (_e336 + vec2<i32>(1i, 1i));
                            let _e375 = (((_e372 % _e339) + _e339) % _e339);
                            let _e384 = textureLoad(global_5, vec3<i32>(select((_e344 - _e342), _e342, (_e342 < _e338)).x, clamp(_e336.y, 0i, _e350), 0i).xy, 0i);
                            let _e387 = textureLoad(global_5, vec3<i32>(select((_e344 - _e355), _e355, (_e355 < _e338)).x, clamp(_e352.y, 0i, _e350), 0i).xy, 0i);
                            let _e390 = textureLoad(global_5, vec3<i32>(select((_e344 - _e365), _e365, (_e365 < _e338)).x, clamp(_e362.y, 0i, _e350), 0i).xy, 0i);
                            let _e393 = textureLoad(global_5, vec3<i32>(select((_e344 - _e375), _e375, (_e375 < _e338)).x, clamp(_e372.y, 0i, _e350), 0i).xy, 0i);
                            let _e395 = (_e317 - vec2<f32>(_e336));
                            let _e413 = mix((mix(_e384, _e390, vec4(_e395.x)) + ((_e387 - _e384) * _e395.y)), (mix(_e393, _e387, vec4((1f - _e395.x))) + ((_e390 - _e393) * (1f - _e395.y))), vec4(step(1f, (_e395.x + _e395.y))));
                            let _e414 = vec4((_e332 == 0u));
                            phi_6824_ = select(_e413, _e328, _e414);
                            phi_6826_ = select(_e330, _e413, _e414);
                            phi_6828_ = (_e332 + 1u);
                        }
                    }
                    if !(_e319) {
                        let _e585 = local_6;
                        phi_9480_ = _e585;
                    } else {
                        let _e422 = local_3;
                        let _e424 = local_4;
                        phi_9480_ = mix(_e422, _e424, vec4(fract(f32())));
                    }
                    let _e427 = phi_9480_;
                    phi_9495_ = _e427;
                    if ((_e295 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e427.x, _e427.y, _e427.z, select(0f, 1f, ((i32((round((_e427.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e444 = phi_9495_;
                    phi_9496_ = _e444;
                    break;
                }
            }
            let _e446 = phi_9496_;
            let _e450 = global.member[_e71].member;
            let _e454 = global.member[_e71].member_3;
            let _e456 = _e259.xyz;
            let _e460 = fma((_e446.xyz - _e456), vec3(_e454.w), _e456);
            let _e464 = fma((_e446.w - 1f), _e454.w, _e259.w);
            let _e466 = fma(2.0078433f, step(_e464, -0.50392157f), _e464);
            let _e468 = fma(-2.0078433f, step(1.5039216f, _e466), _e466);
            let _e471 = fma(2.0078433f, step(_e460.x, -1.0039216f), _e460.x);
            let _e476 = fma(2.0078433f, step(_e460.y, -1.0039216f), _e460.y);
            let _e481 = fma(2.0078433f, step(_e460.z, -1.0039216f), _e460.z);
            let _e486 = _e454.xyz;
            let _e489 = fma((_e450.xyz - _e486), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e471), _e471), fma(-2.0078433f, step(1.0039216f, _e476), _e476), fma(-2.0078433f, step(1.0039216f, _e481), _e481), _e468).xyz, _e486);
            let _e491 = fma(_e468, _e450.w, 0f);
            let _e494 = fma(2.0078433f, step(_e489.x, -0.50392157f), _e489.x);
            let _e500 = fma(2.0078433f, step(_e489.y, -0.50392157f), _e489.y);
            let _e506 = fma(2.0078433f, step(_e489.z, -0.50392157f), _e489.z);
            let _e511 = fma(2.0078433f, step(_e491, -0.50392157f), _e491);
            let _e514 = clamp(fma(-2.0078433f, step(1.5039216f, _e511), _e511), 0f, 1f);
            let _e515 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e494), _e494), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e500), _e500), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e506), _e506), 0f, 1f), _e514);
            let _e525 = vec4<f32>(_e515.x, _e515.y, _e515.z, 0.03137255f);
            let _e529 = global_3.member[_e63].member_4;
            phi_11528_ = _e525;
            if (_e529 > 0u) {
                let _e550 = (f32(((_e529 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e525, vec4<f32>((f32(((_e529 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e529 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e529 >> u32(8u)) & 255u)) * 0.003921569f), _e550), vec4(_e550));
            }
            let _e555 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e514);
            phi_11530_ = _e555;
            phi_11531_ = true;
            break;
        }
    }
    let _e557 = phi_11529_;
    let _e559 = phi_11530_;
    let _e561 = phi_11531_;
    if !(_e561) {
        discard;
    }
    global_12 = _e559;
    global_13 = _e557;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    function_();
    let _e10 = global_12;
    let _e11 = global_13;
    return FragmentOutput(_e10, _e11);
}
