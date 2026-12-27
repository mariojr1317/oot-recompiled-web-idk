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
                            let _e154 = (_e151.x - 1i);
                            let _e158 = (_e151.y - 1i);
                            let _e160 = (_e149 + vec2<i32>(0i, 1i));
                            let _e165 = (_e149 + vec2<i32>(1i, 0i));
                            let _e170 = (_e149 + vec2<i32>(1i, 1i));
                            let _e177 = textureLoad(global_4, vec3<i32>(clamp(_e149.x, 0i, _e154), clamp(_e149.y, 0i, _e158), 0i).xy, 0i);
                            let _e180 = textureLoad(global_4, vec3<i32>(clamp(_e160.x, 0i, _e154), clamp(_e160.y, 0i, _e158), 0i).xy, 0i);
                            let _e183 = textureLoad(global_4, vec3<i32>(clamp(_e165.x, 0i, _e154), clamp(_e165.y, 0i, _e158), 0i).xy, 0i);
                            let _e186 = textureLoad(global_4, vec3<i32>(clamp(_e170.x, 0i, _e154), clamp(_e170.y, 0i, _e158), 0i).xy, 0i);
                            let _e188 = (_e130 - vec2<f32>(_e149));
                            let _e206 = mix((mix(_e177, _e183, vec4(_e188.x)) + ((_e180 - _e177) * _e188.y)), (mix(_e186, _e180, vec4((1f - _e188.x))) + ((_e183 - _e186) * (1f - _e188.y))), vec4(step(1f, (_e188.x + _e188.y))));
                            let _e207 = vec4((_e145 == 0u));
                            phi_3923_ = select(_e206, _e141, _e207);
                            phi_3925_ = select(_e143, _e206, _e207);
                            phi_3927_ = (_e145 + 1u);
                        }
                    }
                    if !(_e132) {
                        let _e549 = local_5;
                        phi_6579_ = _e549;
                    } else {
                        let _e215 = local;
                        let _e217 = local_1;
                        phi_6579_ = mix(_e215, _e217, vec4(fract(f32())));
                    }
                    let _e220 = phi_6579_;
                    phi_6594_ = _e220;
                    if ((_e109 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e220.x, _e220.y, _e220.z, select(0f, 1f, ((i32((round((_e220.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e237 = phi_6594_;
                    phi_6595_ = _e237;
                    break;
                }
            }
            let _e239 = phi_6595_;
            let _e240 = global_3.member[_e63].member_2;
            let _e241 = (_e240 + 1u);
            let _e245 = global_1.member[_e241].member_7;
            let _e249 = global_1.member[_e241].member_8;
            let _e253 = global_1.member[_e241].member_9;
            let _e257 = global_1.member[_e241].member_10;
            let _e258 = global_3.member[_e63].member_2;
            let _e259 = (_e258 + 1u);
            let _e263 = global_2.member[_e259].member;
            let _e267 = global_2.member[_e259].member_1;
            let _e271 = global_2.member[_e259].member_4;
            let _e275 = global_2.member[_e259].member_6;
            switch i32(0u) {
                default: {
                    let _e281 = local_2;
                    let _e282 = (_e281 * vec2<f32>(_e245, _e249));
                    phi_6695_ = _e282;
                    if !(((_e275 & 2u) != 0u)) {
                        phi_6695_ = (round((_e282 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e288 = phi_6695_;
                    phi_6708_ = _e288;
                    if ((_e275 & 32u) != 0u) {
                        phi_6708_ = (_e288 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e293 = phi_6708_;
                    let _e297 = fma(_e293, _e267, ((vec2<f32>(_e253, _e257) * _e263) * vec2<f32>(-0.25f, -0.25f)));
                    let _e299 = ((_e275 & 16u) != 0u);
                    if _e299 {
                        let _e300 = _e271.xy;
                        let _e302 = (_e300 / _e267);
                        let _e305 = textureSampleGrad(global_5, global_7, (_e297 / _e300), (_e66 / _e302), (_e67 / _e302));
                        phi_9496_ = _e305;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e308 = phi_6824_;
                        let _e310 = phi_6826_;
                        let _e312 = phi_6828_;
                        local_3 = _e310;
                        local_4 = _e308;
                        local_6 = _e310;
                        if (_e312 < select(1u, 2u, _e299)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e316 = vec2<i32>(floor(_e297));
                            let _e318 = vec2<i32>(_e271.xy);
                            let _e319 = (vec2<i32>(1i, 1i) * _e318);
                            let _e322 = (((_e316 % _e319) + _e319) % _e319);
                            let _e324 = (_e319 - vec2<i32>(1i, 1i));
                            let _e326 = select((_e324 - _e322), _e322, (_e322 < _e318));
                            let _e330 = ((((_e316 + vec2<i32>(0i, 1i)) % _e319) + _e319) % _e319);
                            let _e333 = select((_e324 - _e330), _e330, (_e330 < _e318));
                            let _e337 = ((((_e316 + vec2<i32>(1i, 0i)) % _e319) + _e319) % _e319);
                            let _e340 = select((_e324 - _e337), _e337, (_e337 < _e318));
                            let _e344 = ((((_e316 + vec2<i32>(1i, 1i)) % _e319) + _e319) % _e319);
                            let _e347 = select((_e324 - _e344), _e344, (_e344 < _e318));
                            let _e352 = textureLoad(global_5, vec3<i32>(_e326.x, _e326.y, 0i).xy, 0i);
                            let _e357 = textureLoad(global_5, vec3<i32>(_e333.x, _e333.y, 0i).xy, 0i);
                            let _e362 = textureLoad(global_5, vec3<i32>(_e340.x, _e340.y, 0i).xy, 0i);
                            let _e367 = textureLoad(global_5, vec3<i32>(_e347.x, _e347.y, 0i).xy, 0i);
                            let _e369 = (_e297 - vec2<f32>(_e316));
                            let _e387 = mix((mix(_e352, _e362, vec4(_e369.x)) + ((_e357 - _e352) * _e369.y)), (mix(_e367, _e357, vec4((1f - _e369.x))) + ((_e362 - _e367) * (1f - _e369.y))), vec4(step(1f, (_e369.x + _e369.y))));
                            let _e388 = vec4((_e312 == 0u));
                            phi_6824_ = select(_e387, _e308, _e388);
                            phi_6826_ = select(_e310, _e387, _e388);
                            phi_6828_ = (_e312 + 1u);
                        }
                    }
                    if !(_e299) {
                        let _e562 = local_6;
                        phi_9480_ = _e562;
                    } else {
                        let _e396 = local_3;
                        let _e398 = local_4;
                        phi_9480_ = mix(_e396, _e398, vec4(fract(f32())));
                    }
                    let _e401 = phi_9480_;
                    phi_9495_ = _e401;
                    if ((_e275 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e401.x, _e401.y, _e401.z, select(0f, 1f, ((i32((round((_e401.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e418 = phi_9495_;
                    phi_9496_ = _e418;
                    break;
                }
            }
            let _e420 = phi_9496_;
            let _e424 = global.member[_e71].member;
            let _e428 = global.member[_e71].member_3;
            let _e433 = global.member[_e71].member_1[0i];
            let _e435 = _e424.xyz;
            let _e439 = fma((_e420.xyz - _e435), vec3(_e433), _e239.xyz);
            let _e443 = fma((_e420.w - 1f), _e433, _e239.w);
            let _e445 = fma(2.0078433f, step(_e443, -0.50392157f), _e443);
            let _e447 = fma(-2.0078433f, step(1.5039216f, _e445), _e445);
            let _e450 = fma(2.0078433f, step(_e439.x, -1.0039216f), _e439.x);
            let _e455 = fma(2.0078433f, step(_e439.y, -1.0039216f), _e439.y);
            let _e460 = fma(2.0078433f, step(_e439.z, -1.0039216f), _e439.z);
            let _e464 = _e428.xyz;
            let _e467 = fma((_e435 - _e464), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e450), _e450), fma(-2.0078433f, step(1.0039216f, _e455), _e455), fma(-2.0078433f, step(1.0039216f, _e460), _e460), _e447).xyz, _e464);
            let _e468 = fma(0f, 0f, _e447);
            let _e471 = fma(2.0078433f, step(_e467.x, -0.50392157f), _e467.x);
            let _e477 = fma(2.0078433f, step(_e467.y, -0.50392157f), _e467.y);
            let _e483 = fma(2.0078433f, step(_e467.z, -0.50392157f), _e467.z);
            let _e488 = fma(2.0078433f, step(_e468, -0.50392157f), _e468);
            let _e491 = clamp(fma(-2.0078433f, step(1.5039216f, _e488), _e488), 0f, 1f);
            let _e492 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e471), _e471), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e477), _e477), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e483), _e483), 0f, 1f), _e491);
            let _e502 = vec4<f32>(_e492.x, _e492.y, _e492.z, 0.03137255f);
            let _e506 = global_3.member[_e63].member_4;
            phi_11528_ = _e502;
            if (_e506 > 0u) {
                let _e527 = (f32(((_e506 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e502, vec4<f32>((f32(((_e506 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e506 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e506 >> u32(8u)) & 255u)) * 0.003921569f), _e527), vec4(_e527));
            }
            let _e532 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e491);
            phi_11530_ = _e532;
            phi_11531_ = true;
            break;
        }
    }
    let _e534 = phi_11529_;
    let _e536 = phi_11530_;
    let _e538 = phi_11531_;
    if !(_e538) {
        discard;
    }
    global_12 = _e536;
    global_13 = _e534;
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
