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
    let _e63 = global_10;
    let _e64 = global_11;
    switch i32(0u) {
        default: {
            let _e67 = dpdx(_e62);
            let _e68 = dpdy(_e62);
            let _e72 = global_3.member[_e64].member;
            if (_e61.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e77 = global_3.member[_e64].member_2;
            let _e81 = global_1.member[_e77].member_7;
            let _e85 = global_1.member[_e77].member_8;
            let _e89 = global_1.member[_e77].member_9;
            let _e93 = global_1.member[_e77].member_10;
            let _e94 = global_3.member[_e64].member_2;
            let _e98 = global_2.member[_e94].member;
            let _e102 = global_2.member[_e94].member_1;
            let _e106 = global_2.member[_e94].member_4;
            let _e110 = global_2.member[_e94].member_6;
            switch i32(0u) {
                default: {
                    let _e114 = (_e62 * 1f);
                    let _e116 = (_e114 * vec2<f32>(_e81, _e85));
                    phi_3800_ = _e116;
                    local_2 = _e114;
                    if !(((_e110 & 2u) != 0u)) {
                        phi_3800_ = (round((_e116 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e122 = phi_3800_;
                    phi_3806_ = _e122;
                    if ((_e110 & 32u) != 0u) {
                        phi_3806_ = (_e122 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e127 = phi_3806_;
                    let _e131 = fma(_e127, _e102, ((vec2<f32>(_e89, _e93) * _e98) * vec2<f32>(-0.25f, -0.25f)));
                    let _e133 = ((_e110 & 16u) != 0u);
                    if _e133 {
                        let _e134 = _e106.xy;
                        let _e136 = (_e134 / _e102);
                        let _e139 = textureSampleGrad(global_4, global_6, (_e131 / _e134), (_e67 / _e136), (_e68 / _e136));
                        phi_6595_ = _e139;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e142 = phi_3923_;
                        let _e144 = phi_3925_;
                        let _e146 = phi_3927_;
                        local = _e144;
                        local_1 = _e142;
                        local_5 = _e144;
                        if (_e146 < select(1u, 2u, _e133)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e150 = vec2<i32>(floor(_e131));
                            let _e152 = vec2<i32>(_e106.xy);
                            let _e153 = (vec2<i32>(1i, 1i) * _e152);
                            let _e156 = (((_e150 % _e153) + _e153) % _e153);
                            let _e158 = (_e153 - vec2<i32>(1i, 1i));
                            let _e160 = select((_e158 - _e156), _e156, (_e156 < _e152));
                            let _e164 = ((((_e150 + vec2<i32>(0i, 1i)) % _e153) + _e153) % _e153);
                            let _e167 = select((_e158 - _e164), _e164, (_e164 < _e152));
                            let _e171 = ((((_e150 + vec2<i32>(1i, 0i)) % _e153) + _e153) % _e153);
                            let _e174 = select((_e158 - _e171), _e171, (_e171 < _e152));
                            let _e178 = ((((_e150 + vec2<i32>(1i, 1i)) % _e153) + _e153) % _e153);
                            let _e181 = select((_e158 - _e178), _e178, (_e178 < _e152));
                            let _e186 = textureLoad(global_4, vec3<i32>(_e160.x, _e160.y, 0i).xy, 0i);
                            let _e191 = textureLoad(global_4, vec3<i32>(_e167.x, _e167.y, 0i).xy, 0i);
                            let _e196 = textureLoad(global_4, vec3<i32>(_e174.x, _e174.y, 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(_e181.x, _e181.y, 0i).xy, 0i);
                            let _e203 = (_e131 - vec2<f32>(_e150));
                            let _e221 = mix((mix(_e186, _e196, vec4(_e203.x)) + ((_e191 - _e186) * _e203.y)), (mix(_e201, _e191, vec4((1f - _e203.x))) + ((_e196 - _e201) * (1f - _e203.y))), vec4(step(1f, (_e203.x + _e203.y))));
                            let _e222 = vec4((_e146 == 0u));
                            phi_3923_ = select(_e221, _e142, _e222);
                            phi_3925_ = select(_e144, _e221, _e222);
                            phi_3927_ = (_e146 + 1u);
                        }
                    }
                    if !(_e133) {
                        let _e566 = local_5;
                        phi_6579_ = _e566;
                    } else {
                        let _e230 = local;
                        let _e232 = local_1;
                        phi_6579_ = mix(_e230, _e232, vec4(fract(f32())));
                    }
                    let _e235 = phi_6579_;
                    phi_6594_ = _e235;
                    if ((_e110 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e235.x, _e235.y, _e235.z, select(0f, 1f, ((i32((round((_e235.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e252 = phi_6594_;
                    phi_6595_ = _e252;
                    break;
                }
            }
            let _e254 = phi_6595_;
            let _e255 = global_3.member[_e64].member_2;
            let _e256 = (_e255 + 1u);
            let _e260 = global_1.member[_e256].member_7;
            let _e264 = global_1.member[_e256].member_8;
            let _e268 = global_1.member[_e256].member_9;
            let _e272 = global_1.member[_e256].member_10;
            let _e273 = global_3.member[_e64].member_2;
            let _e274 = (_e273 + 1u);
            let _e278 = global_2.member[_e274].member;
            let _e282 = global_2.member[_e274].member_1;
            let _e286 = global_2.member[_e274].member_4;
            let _e290 = global_2.member[_e274].member_6;
            switch i32(0u) {
                default: {
                    let _e296 = local_2;
                    let _e297 = (_e296 * vec2<f32>(_e260, _e264));
                    phi_6695_ = _e297;
                    if !(((_e290 & 2u) != 0u)) {
                        phi_6695_ = (round((_e297 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e303 = phi_6695_;
                    phi_6708_ = _e303;
                    if ((_e290 & 32u) != 0u) {
                        phi_6708_ = (_e303 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e308 = phi_6708_;
                    let _e312 = fma(_e308, _e282, ((vec2<f32>(_e268, _e272) * _e278) * vec2<f32>(-0.25f, -0.25f)));
                    let _e314 = ((_e290 & 16u) != 0u);
                    if _e314 {
                        let _e315 = _e286.xy;
                        let _e317 = (_e315 / _e282);
                        let _e320 = textureSampleGrad(global_5, global_7, (_e312 / _e315), (_e67 / _e317), (_e68 / _e317));
                        phi_9496_ = _e320;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e323 = phi_6824_;
                        let _e325 = phi_6826_;
                        let _e327 = phi_6828_;
                        local_3 = _e325;
                        local_4 = _e323;
                        local_6 = _e325;
                        if (_e327 < select(1u, 2u, _e314)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e331 = vec2<i32>(floor(_e312));
                            let _e333 = vec2<i32>(_e286.xy);
                            let _e334 = (vec2<i32>(1i, 1i) * _e333);
                            let _e337 = (((_e331 % _e334) + _e334) % _e334);
                            let _e339 = (_e334 - vec2<i32>(1i, 1i));
                            let _e341 = select((_e339 - _e337), _e337, (_e337 < _e333));
                            let _e345 = ((((_e331 + vec2<i32>(0i, 1i)) % _e334) + _e334) % _e334);
                            let _e348 = select((_e339 - _e345), _e345, (_e345 < _e333));
                            let _e352 = ((((_e331 + vec2<i32>(1i, 0i)) % _e334) + _e334) % _e334);
                            let _e355 = select((_e339 - _e352), _e352, (_e352 < _e333));
                            let _e359 = ((((_e331 + vec2<i32>(1i, 1i)) % _e334) + _e334) % _e334);
                            let _e362 = select((_e339 - _e359), _e359, (_e359 < _e333));
                            let _e367 = textureLoad(global_5, vec3<i32>(_e341.x, _e341.y, 0i).xy, 0i);
                            let _e372 = textureLoad(global_5, vec3<i32>(_e348.x, _e348.y, 0i).xy, 0i);
                            let _e377 = textureLoad(global_5, vec3<i32>(_e355.x, _e355.y, 0i).xy, 0i);
                            let _e382 = textureLoad(global_5, vec3<i32>(_e362.x, _e362.y, 0i).xy, 0i);
                            let _e384 = (_e312 - vec2<f32>(_e331));
                            let _e402 = mix((mix(_e367, _e377, vec4(_e384.x)) + ((_e372 - _e367) * _e384.y)), (mix(_e382, _e372, vec4((1f - _e384.x))) + ((_e377 - _e382) * (1f - _e384.y))), vec4(step(1f, (_e384.x + _e384.y))));
                            let _e403 = vec4((_e327 == 0u));
                            phi_6824_ = select(_e402, _e323, _e403);
                            phi_6826_ = select(_e325, _e402, _e403);
                            phi_6828_ = (_e327 + 1u);
                        }
                    }
                    if !(_e314) {
                        let _e579 = local_6;
                        phi_9480_ = _e579;
                    } else {
                        let _e411 = local_3;
                        let _e413 = local_4;
                        phi_9480_ = mix(_e411, _e413, vec4(fract(f32())));
                    }
                    let _e416 = phi_9480_;
                    phi_9495_ = _e416;
                    if ((_e290 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e416.x, _e416.y, _e416.z, select(0f, 1f, ((i32((round((_e416.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e433 = phi_9495_;
                    phi_9496_ = _e433;
                    break;
                }
            }
            let _e435 = phi_9496_;
            let _e439 = global.member[_e72].member;
            let _e443 = global.member[_e72].member_3;
            let _e448 = global.member[_e72].member_1[0i];
            let _e450 = _e439.xyz;
            let _e454 = fma((_e435.xyz - _e450), vec3(_e448), _e254.xyz);
            let _e459 = fma((_e435.w - _e254.w), _e443.w, _e254.w);
            let _e461 = fma(2.0078433f, step(_e459, -0.50392157f), _e459);
            let _e463 = fma(-2.0078433f, step(1.5039216f, _e461), _e461);
            let _e466 = fma(2.0078433f, step(_e454.x, -1.0039216f), _e454.x);
            let _e471 = fma(2.0078433f, step(_e454.y, -1.0039216f), _e454.y);
            let _e476 = fma(2.0078433f, step(_e454.z, -1.0039216f), _e454.z);
            let _e480 = _e443.xyz;
            let _e483 = fma((_e450 - _e480), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e466), _e466), fma(-2.0078433f, step(1.0039216f, _e471), _e471), fma(-2.0078433f, step(1.0039216f, _e476), _e476), _e463).xyz, _e480);
            let _e485 = fma(_e463, _e63.w, 0f);
            let _e488 = fma(2.0078433f, step(_e483.x, -0.50392157f), _e483.x);
            let _e494 = fma(2.0078433f, step(_e483.y, -0.50392157f), _e483.y);
            let _e500 = fma(2.0078433f, step(_e483.z, -0.50392157f), _e483.z);
            let _e505 = fma(2.0078433f, step(_e485, -0.50392157f), _e485);
            let _e508 = clamp(fma(-2.0078433f, step(1.5039216f, _e505), _e505), 0f, 1f);
            let _e509 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e488), _e488), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e494), _e494), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e500), _e500), 0f, 1f), _e508);
            let _e519 = vec4<f32>(_e509.x, _e509.y, _e509.z, 0.03137255f);
            let _e523 = global_3.member[_e64].member_4;
            phi_11528_ = _e519;
            if (_e523 > 0u) {
                let _e544 = (f32(((_e523 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e519, vec4<f32>((f32(((_e523 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e523 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e523 >> u32(8u)) & 255u)) * 0.003921569f), _e544), vec4(_e544));
            }
            let _e549 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e508);
            phi_11530_ = _e549;
            phi_11531_ = true;
            break;
        }
    }
    let _e551 = phi_11529_;
    let _e553 = phi_11530_;
    let _e555 = phi_11531_;
    if !(_e555) {
        discard;
    }
    global_12 = _e553;
    global_13 = _e551;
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
