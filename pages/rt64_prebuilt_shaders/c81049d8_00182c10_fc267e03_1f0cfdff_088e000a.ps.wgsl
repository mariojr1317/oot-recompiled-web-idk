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
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;

    let _e60 = global_8;
    let _e61 = global_9;
    let _e62 = global_10;
    let _e63 = global_11;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e61);
            let _e67 = dpdy(_e61);
            let _e71 = global_3.member[_e63].member;
            if (_e60.z > 0.9980469f) {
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
                    let _e113 = (_e61 * 1f);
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
                        let _e540 = local_5;
                        phi_6579_ = _e540;
                    } else {
                        let _e229 = local;
                        let _e231 = local_1;
                        phi_6579_ = mix(_e229, _e231, vec4(fract(f32())));
                    }
                    let _e234 = phi_6579_;
                    phi_6595_ = _e234;
                    break;
                }
            }
            let _e236 = phi_6595_;
            let _e237 = global_3.member[_e63].member_2;
            let _e238 = (_e237 + 1u);
            let _e242 = global_1.member[_e238].member_7;
            let _e246 = global_1.member[_e238].member_8;
            let _e250 = global_1.member[_e238].member_9;
            let _e254 = global_1.member[_e238].member_10;
            let _e255 = global_3.member[_e63].member_2;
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
                        let _e302 = textureSampleGrad(global_5, global_7, (_e294 / _e297), (_e66 / _e299), (_e67 / _e299));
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
                        let _e552 = local_6;
                        phi_9480_ = _e552;
                    } else {
                        let _e393 = local_3;
                        let _e395 = local_4;
                        phi_9480_ = mix(_e393, _e395, vec4(fract(f32())));
                    }
                    let _e398 = phi_9480_;
                    phi_9496_ = _e398;
                    break;
                }
            }
            let _e400 = phi_9496_;
            let _e404 = global.member[_e71].member;
            let _e408 = global.member[_e71].member_3;
            let _e410 = _e236.xyz;
            let _e414 = fma((_e400.xyz - _e410), vec3(_e408.w), _e410);
            let _e415 = fma(0f, 0f, 1f);
            let _e417 = fma(2.0078433f, step(_e415, -0.50392157f), _e415);
            let _e419 = fma(-2.0078433f, step(1.5039216f, _e417), _e417);
            let _e422 = fma(2.0078433f, step(_e414.x, -0.50392157f), _e414.x);
            let _e427 = fma(2.0078433f, step(_e414.y, -0.50392157f), _e414.y);
            let _e432 = fma(2.0078433f, step(_e414.z, -0.50392157f), _e414.z);
            let _e438 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e422), _e422), fma(-2.0078433f, step(1.5039216f, _e427), _e427), fma(-2.0078433f, step(1.5039216f, _e432), _e432), _e419).xyz, _e404.xyz, vec3<f32>(0f, 0f, 0f));
            let _e440 = fma(_e419, _e404.w, 0f);
            let _e443 = fma(2.0078433f, step(_e438.x, -0.50392157f), _e438.x);
            let _e449 = fma(2.0078433f, step(_e438.y, -0.50392157f), _e438.y);
            let _e455 = fma(2.0078433f, step(_e438.z, -0.50392157f), _e438.z);
            let _e460 = fma(2.0078433f, step(_e440, -0.50392157f), _e440);
            let _e464 = clamp(fma(-2.0078433f, step(1.5039216f, _e460), _e460), 0f, 1f);
            let _e468 = global.member[_e71].member_4;
            let _e479 = ((((_e468.xyz * _e62.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e443), _e443), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e449), _e449), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e455), _e455), 0f, 1f), _e460).xyz * (1f - _e62.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e483 = vec4<f32>(_e479.x, _e479.y, _e479.z, _e464);
            let _e493 = vec4<f32>(_e483.x, _e483.y, _e483.z, 0.03137255f);
            let _e497 = global_3.member[_e63].member_4;
            phi_11528_ = _e493;
            if (_e497 > 0u) {
                let _e518 = (f32(((_e497 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e493, vec4<f32>((f32(((_e497 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e497 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e497 >> u32(8u)) & 255u)) * 0.003921569f), _e518), vec4(_e518));
            }
            let _e523 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e464);
            phi_11530_ = _e523;
            phi_11531_ = true;
            break;
        }
    }
    let _e525 = phi_11529_;
    let _e527 = phi_11530_;
    let _e529 = phi_11531_;
    if !(_e529) {
        discard;
    }
    global_12 = _e527;
    global_13 = _e525;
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
