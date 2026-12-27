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
                            let _e159 = select((_e157 - _e155), _e155, (_e155 < _e151));
                            let _e163 = ((((_e149 + vec2<i32>(0i, 1i)) % _e152) + _e152) % _e152);
                            let _e166 = select((_e157 - _e163), _e163, (_e163 < _e151));
                            let _e170 = ((((_e149 + vec2<i32>(1i, 0i)) % _e152) + _e152) % _e152);
                            let _e173 = select((_e157 - _e170), _e170, (_e170 < _e151));
                            let _e177 = ((((_e149 + vec2<i32>(1i, 1i)) % _e152) + _e152) % _e152);
                            let _e180 = select((_e157 - _e177), _e177, (_e177 < _e151));
                            let _e185 = textureLoad(global_4, vec3<i32>(_e159.x, _e159.y, 0i).xy, 0i);
                            let _e190 = textureLoad(global_4, vec3<i32>(_e166.x, _e166.y, 0i).xy, 0i);
                            let _e195 = textureLoad(global_4, vec3<i32>(_e173.x, _e173.y, 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(_e180.x, _e180.y, 0i).xy, 0i);
                            let _e202 = (_e130 - vec2<f32>(_e149));
                            let _e220 = mix((mix(_e185, _e195, vec4(_e202.x)) + ((_e190 - _e185) * _e202.y)), (mix(_e200, _e190, vec4((1f - _e202.x))) + ((_e195 - _e200) * (1f - _e202.y))), vec4(step(1f, (_e202.x + _e202.y))));
                            let _e221 = vec4((_e145 == 0u));
                            phi_3923_ = select(_e220, _e141, _e221);
                            phi_3925_ = select(_e143, _e220, _e221);
                            phi_3927_ = (_e145 + 1u);
                        }
                    }
                    if !(_e132) {
                        let _e564 = local_5;
                        phi_6579_ = _e564;
                    } else {
                        let _e229 = local;
                        let _e231 = local_1;
                        phi_6579_ = mix(_e229, _e231, vec4(fract(f32())));
                    }
                    let _e234 = phi_6579_;
                    phi_6594_ = _e234;
                    if ((_e109 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e234.x, _e234.y, _e234.z, select(0f, 1f, ((i32((round((_e234.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e251 = phi_6594_;
                    phi_6595_ = _e251;
                    break;
                }
            }
            let _e253 = phi_6595_;
            let _e254 = global_3.member[_e63].member_2;
            let _e255 = (_e254 + 1u);
            let _e259 = global_1.member[_e255].member_7;
            let _e263 = global_1.member[_e255].member_8;
            let _e267 = global_1.member[_e255].member_9;
            let _e271 = global_1.member[_e255].member_10;
            let _e272 = global_3.member[_e63].member_2;
            let _e273 = (_e272 + 1u);
            let _e277 = global_2.member[_e273].member;
            let _e281 = global_2.member[_e273].member_1;
            let _e285 = global_2.member[_e273].member_4;
            let _e289 = global_2.member[_e273].member_6;
            switch i32(0u) {
                default: {
                    let _e295 = local_2;
                    let _e296 = (_e295 * vec2<f32>(_e259, _e263));
                    phi_6695_ = _e296;
                    if !(((_e289 & 2u) != 0u)) {
                        phi_6695_ = (round((_e296 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e302 = phi_6695_;
                    phi_6708_ = _e302;
                    if ((_e289 & 32u) != 0u) {
                        phi_6708_ = (_e302 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e307 = phi_6708_;
                    let _e311 = fma(_e307, _e281, ((vec2<f32>(_e267, _e271) * _e277) * vec2<f32>(-0.25f, -0.25f)));
                    let _e313 = ((_e289 & 16u) != 0u);
                    if _e313 {
                        let _e314 = _e285.xy;
                        let _e316 = (_e314 / _e281);
                        let _e319 = textureSampleGrad(global_5, global_7, (_e311 / _e314), (_e66 / _e316), (_e67 / _e316));
                        phi_9496_ = _e319;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e322 = phi_6824_;
                        let _e324 = phi_6826_;
                        let _e326 = phi_6828_;
                        local_3 = _e324;
                        local_4 = _e322;
                        local_6 = _e324;
                        if (_e326 < select(1u, 2u, _e313)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e330 = vec2<i32>(floor(_e311));
                            let _e332 = vec2<i32>(_e285.xy);
                            let _e333 = (vec2<i32>(1i, 1i) * _e332);
                            let _e336 = (((_e330 % _e333) + _e333) % _e333);
                            let _e338 = (_e333 - vec2<i32>(1i, 1i));
                            let _e340 = select((_e338 - _e336), _e336, (_e336 < _e332));
                            let _e344 = ((((_e330 + vec2<i32>(0i, 1i)) % _e333) + _e333) % _e333);
                            let _e347 = select((_e338 - _e344), _e344, (_e344 < _e332));
                            let _e351 = ((((_e330 + vec2<i32>(1i, 0i)) % _e333) + _e333) % _e333);
                            let _e354 = select((_e338 - _e351), _e351, (_e351 < _e332));
                            let _e358 = ((((_e330 + vec2<i32>(1i, 1i)) % _e333) + _e333) % _e333);
                            let _e361 = select((_e338 - _e358), _e358, (_e358 < _e332));
                            let _e366 = textureLoad(global_5, vec3<i32>(_e340.x, _e340.y, 0i).xy, 0i);
                            let _e371 = textureLoad(global_5, vec3<i32>(_e347.x, _e347.y, 0i).xy, 0i);
                            let _e376 = textureLoad(global_5, vec3<i32>(_e354.x, _e354.y, 0i).xy, 0i);
                            let _e381 = textureLoad(global_5, vec3<i32>(_e361.x, _e361.y, 0i).xy, 0i);
                            let _e383 = (_e311 - vec2<f32>(_e330));
                            let _e401 = mix((mix(_e366, _e376, vec4(_e383.x)) + ((_e371 - _e366) * _e383.y)), (mix(_e381, _e371, vec4((1f - _e383.x))) + ((_e376 - _e381) * (1f - _e383.y))), vec4(step(1f, (_e383.x + _e383.y))));
                            let _e402 = vec4((_e326 == 0u));
                            phi_6824_ = select(_e401, _e322, _e402);
                            phi_6826_ = select(_e324, _e401, _e402);
                            phi_6828_ = (_e326 + 1u);
                        }
                    }
                    if !(_e313) {
                        let _e577 = local_6;
                        phi_9480_ = _e577;
                    } else {
                        let _e410 = local_3;
                        let _e412 = local_4;
                        phi_9480_ = mix(_e410, _e412, vec4(fract(f32())));
                    }
                    let _e415 = phi_9480_;
                    phi_9495_ = _e415;
                    if ((_e289 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e415.x, _e415.y, _e415.z, select(0f, 1f, ((i32((round((_e415.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e432 = phi_9495_;
                    phi_9496_ = _e432;
                    break;
                }
            }
            let _e434 = phi_9496_;
            let _e438 = global.member[_e71].member;
            let _e442 = global.member[_e71].member_3;
            let _e447 = global.member[_e71].member_1[0i];
            let _e449 = _e438.xyz;
            let _e453 = fma((_e434.xyz - _e449), vec3(_e447), _e253.xyz);
            let _e457 = fma((_e434.w - _e253.w), _e447, _e253.w);
            let _e459 = fma(2.0078433f, step(_e457, -0.50392157f), _e457);
            let _e461 = fma(-2.0078433f, step(1.5039216f, _e459), _e459);
            let _e464 = fma(2.0078433f, step(_e453.x, -1.0039216f), _e453.x);
            let _e469 = fma(2.0078433f, step(_e453.y, -1.0039216f), _e453.y);
            let _e474 = fma(2.0078433f, step(_e453.z, -1.0039216f), _e453.z);
            let _e478 = _e442.xyz;
            let _e481 = fma((_e449 - _e478), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e464), _e464), fma(-2.0078433f, step(1.0039216f, _e469), _e469), fma(-2.0078433f, step(1.0039216f, _e474), _e474), _e461).xyz, _e478);
            let _e483 = fma(_e461, _e438.w, 0f);
            let _e486 = fma(2.0078433f, step(_e481.x, -0.50392157f), _e481.x);
            let _e492 = fma(2.0078433f, step(_e481.y, -0.50392157f), _e481.y);
            let _e498 = fma(2.0078433f, step(_e481.z, -0.50392157f), _e481.z);
            let _e503 = fma(2.0078433f, step(_e483, -0.50392157f), _e483);
            let _e506 = clamp(fma(-2.0078433f, step(1.5039216f, _e503), _e503), 0f, 1f);
            let _e507 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e486), _e486), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e492), _e492), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e498), _e498), 0f, 1f), _e506);
            let _e517 = vec4<f32>(_e507.x, _e507.y, _e507.z, 0.03137255f);
            let _e521 = global_3.member[_e63].member_4;
            phi_11528_ = _e517;
            if (_e521 > 0u) {
                let _e542 = (f32(((_e521 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e517, vec4<f32>((f32(((_e521 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e521 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e521 >> u32(8u)) & 255u)) * 0.003921569f), _e542), vec4(_e542));
            }
            let _e547 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e506);
            phi_11530_ = _e547;
            phi_11531_ = true;
            break;
        }
    }
    let _e549 = phi_11529_;
    let _e551 = phi_11530_;
    let _e553 = phi_11531_;
    if !(_e553) {
        discard;
    }
    global_12 = _e551;
    global_13 = _e549;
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
