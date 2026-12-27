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
    var phi_692_: vec2<f32>;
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

    let _e62 = global_8;
    let _e63 = global_9;
    let _e64 = global_11;
    switch i32(0u) {
        default: {
            let _e67 = dpdx(_e63);
            let _e68 = dpdy(_e63);
            let _e72 = global_3.member[_e64].member;
            if (_e62.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e77 = global_3.member[_e64].member_9;
            let _e81 = global_3.member[_e64].member_10;
            let _e85 = global_3.member[_e64].member_11;
            let _e89 = global_3.member[_e64].member_12;
            phi_692_ = _e63;
            if (_e85 >= _e77) {
                phi_692_ = clamp(_e63, vec2<f32>(_e77, _e81), vec2<f32>(_e85, _e89));
            }
            let _e95 = phi_692_;
            let _e99 = global_3.member[_e64].member_2;
            let _e103 = global_1.member[_e99].member_7;
            let _e107 = global_1.member[_e99].member_8;
            let _e111 = global_1.member[_e99].member_9;
            let _e115 = global_1.member[_e99].member_10;
            let _e116 = global_3.member[_e64].member_2;
            let _e120 = global_2.member[_e116].member;
            let _e124 = global_2.member[_e116].member_1;
            let _e128 = global_2.member[_e116].member_4;
            let _e132 = global_2.member[_e116].member_6;
            switch i32(0u) {
                default: {
                    let _e136 = (_e95 * 1f);
                    let _e138 = (_e136 * vec2<f32>(_e103, _e107));
                    phi_3800_ = _e138;
                    local_2 = _e136;
                    if !(((_e132 & 2u) != 0u)) {
                        phi_3800_ = (round((_e138 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e144 = phi_3800_;
                    phi_3806_ = _e144;
                    if ((_e132 & 32u) != 0u) {
                        phi_3806_ = (_e144 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e149 = phi_3806_;
                    let _e153 = fma(_e149, _e124, ((vec2<f32>(_e111, _e115) * _e120) * vec2<f32>(-0.25f, -0.25f)));
                    let _e155 = ((_e132 & 16u) != 0u);
                    if _e155 {
                        let _e156 = _e128.xy;
                        let _e158 = (_e156 / _e124);
                        let _e161 = textureSampleGrad(global_4, global_6, (_e153 / _e156), (_e67 / _e158), (_e68 / _e158));
                        phi_6595_ = _e161;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e164 = phi_3923_;
                        let _e166 = phi_3925_;
                        let _e168 = phi_3927_;
                        local = _e166;
                        local_1 = _e164;
                        local_5 = _e166;
                        if (_e168 < select(1u, 2u, _e155)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e172 = vec2<i32>(floor(_e153));
                            let _e174 = vec2<i32>(_e128.xy);
                            let _e175 = (vec2<i32>(1i, 1i) * _e174);
                            let _e178 = (((_e172 % _e175) + _e175) % _e175);
                            let _e180 = (_e175 - vec2<i32>(1i, 1i));
                            let _e182 = select((_e180 - _e178), _e178, (_e178 < _e174));
                            let _e186 = ((((_e172 + vec2<i32>(0i, 1i)) % _e175) + _e175) % _e175);
                            let _e189 = select((_e180 - _e186), _e186, (_e186 < _e174));
                            let _e193 = ((((_e172 + vec2<i32>(1i, 0i)) % _e175) + _e175) % _e175);
                            let _e196 = select((_e180 - _e193), _e193, (_e193 < _e174));
                            let _e200 = ((((_e172 + vec2<i32>(1i, 1i)) % _e175) + _e175) % _e175);
                            let _e203 = select((_e180 - _e200), _e200, (_e200 < _e174));
                            let _e208 = textureLoad(global_4, vec3<i32>(_e182.x, _e182.y, 0i).xy, 0i);
                            let _e213 = textureLoad(global_4, vec3<i32>(_e189.x, _e189.y, 0i).xy, 0i);
                            let _e218 = textureLoad(global_4, vec3<i32>(_e196.x, _e196.y, 0i).xy, 0i);
                            let _e223 = textureLoad(global_4, vec3<i32>(_e203.x, _e203.y, 0i).xy, 0i);
                            let _e225 = (_e153 - vec2<f32>(_e172));
                            let _e243 = mix((mix(_e208, _e218, vec4(_e225.x)) + ((_e213 - _e208) * _e225.y)), (mix(_e223, _e213, vec4((1f - _e225.x))) + ((_e218 - _e223) * (1f - _e225.y))), vec4(step(1f, (_e225.x + _e225.y))));
                            let _e244 = vec4((_e168 == 0u));
                            phi_3923_ = select(_e243, _e164, _e244);
                            phi_3925_ = select(_e166, _e243, _e244);
                            phi_3927_ = (_e168 + 1u);
                        }
                    }
                    if !(_e155) {
                        let _e596 = local_5;
                        phi_6579_ = _e596;
                    } else {
                        let _e252 = local;
                        let _e254 = local_1;
                        phi_6579_ = mix(_e252, _e254, vec4(fract(f32())));
                    }
                    let _e257 = phi_6579_;
                    phi_6594_ = _e257;
                    if ((_e132 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e257.x, _e257.y, _e257.z, select(0f, 1f, ((i32((round((_e257.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e274 = phi_6594_;
                    phi_6595_ = _e274;
                    break;
                }
            }
            let _e276 = phi_6595_;
            let _e277 = global_3.member[_e64].member_2;
            let _e278 = (_e277 + 1u);
            let _e282 = global_1.member[_e278].member_7;
            let _e286 = global_1.member[_e278].member_8;
            let _e290 = global_1.member[_e278].member_9;
            let _e294 = global_1.member[_e278].member_10;
            let _e295 = global_3.member[_e64].member_2;
            let _e296 = (_e295 + 1u);
            let _e300 = global_2.member[_e296].member;
            let _e304 = global_2.member[_e296].member_1;
            let _e308 = global_2.member[_e296].member_4;
            let _e312 = global_2.member[_e296].member_6;
            switch i32(0u) {
                default: {
                    let _e318 = local_2;
                    let _e319 = (_e318 * vec2<f32>(_e282, _e286));
                    phi_6695_ = _e319;
                    if !(((_e312 & 2u) != 0u)) {
                        phi_6695_ = (round((_e319 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e325 = phi_6695_;
                    phi_6708_ = _e325;
                    if ((_e312 & 32u) != 0u) {
                        phi_6708_ = (_e325 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e330 = phi_6708_;
                    let _e334 = fma(_e330, _e304, ((vec2<f32>(_e290, _e294) * _e300) * vec2<f32>(-0.25f, -0.25f)));
                    let _e336 = ((_e312 & 16u) != 0u);
                    if _e336 {
                        let _e337 = _e308.xy;
                        let _e339 = (_e337 / _e304);
                        let _e342 = textureSampleGrad(global_5, global_7, (_e334 / _e337), (_e67 / _e339), (_e68 / _e339));
                        phi_9496_ = _e342;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e345 = phi_6824_;
                        let _e347 = phi_6826_;
                        let _e349 = phi_6828_;
                        local_3 = _e347;
                        local_4 = _e345;
                        local_6 = _e347;
                        if (_e349 < select(1u, 2u, _e336)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e353 = vec2<i32>(floor(_e334));
                            let _e355 = vec2<i32>(_e308.xy);
                            let _e356 = (vec2<i32>(1i, 1i) * _e355);
                            let _e359 = (((_e353 % _e356) + _e356) % _e356);
                            let _e361 = (_e356 - vec2<i32>(1i, 1i));
                            let _e363 = select((_e361 - _e359), _e359, (_e359 < _e355));
                            let _e367 = ((((_e353 + vec2<i32>(0i, 1i)) % _e356) + _e356) % _e356);
                            let _e370 = select((_e361 - _e367), _e367, (_e367 < _e355));
                            let _e374 = ((((_e353 + vec2<i32>(1i, 0i)) % _e356) + _e356) % _e356);
                            let _e377 = select((_e361 - _e374), _e374, (_e374 < _e355));
                            let _e381 = ((((_e353 + vec2<i32>(1i, 1i)) % _e356) + _e356) % _e356);
                            let _e384 = select((_e361 - _e381), _e381, (_e381 < _e355));
                            let _e389 = textureLoad(global_5, vec3<i32>(_e363.x, _e363.y, 0i).xy, 0i);
                            let _e394 = textureLoad(global_5, vec3<i32>(_e370.x, _e370.y, 0i).xy, 0i);
                            let _e399 = textureLoad(global_5, vec3<i32>(_e377.x, _e377.y, 0i).xy, 0i);
                            let _e404 = textureLoad(global_5, vec3<i32>(_e384.x, _e384.y, 0i).xy, 0i);
                            let _e406 = (_e334 - vec2<f32>(_e353));
                            let _e424 = mix((mix(_e389, _e399, vec4(_e406.x)) + ((_e394 - _e389) * _e406.y)), (mix(_e404, _e394, vec4((1f - _e406.x))) + ((_e399 - _e404) * (1f - _e406.y))), vec4(step(1f, (_e406.x + _e406.y))));
                            let _e425 = vec4((_e349 == 0u));
                            phi_6824_ = select(_e424, _e345, _e425);
                            phi_6826_ = select(_e347, _e424, _e425);
                            phi_6828_ = (_e349 + 1u);
                        }
                    }
                    if !(_e336) {
                        let _e609 = local_6;
                        phi_9480_ = _e609;
                    } else {
                        let _e433 = local_3;
                        let _e435 = local_4;
                        phi_9480_ = mix(_e433, _e435, vec4(fract(f32())));
                    }
                    let _e438 = phi_9480_;
                    phi_9495_ = _e438;
                    if ((_e312 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e438.x, _e438.y, _e438.z, select(0f, 1f, ((i32((round((_e438.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e455 = phi_9495_;
                    phi_9496_ = _e455;
                    break;
                }
            }
            let _e457 = phi_9496_;
            let _e461 = global.member[_e72].member;
            let _e465 = global.member[_e72].member_3;
            let _e470 = global.member[_e72].member_1[0i];
            let _e472 = _e276.xyz;
            let _e475 = fma((_e457.xyz - _e472), vec3(_e470), _e472);
            let _e480 = fma((_e457.w - _e276.w), _e465.w, _e276.w);
            let _e482 = fma(2.0078433f, step(_e480, -0.50392157f), _e480);
            let _e484 = fma(-2.0078433f, step(1.5039216f, _e482), _e482);
            let _e487 = fma(2.0078433f, step(_e475.x, -1.0039216f), _e475.x);
            let _e492 = fma(2.0078433f, step(_e475.y, -1.0039216f), _e475.y);
            let _e497 = fma(2.0078433f, step(_e475.z, -1.0039216f), _e475.z);
            let _e502 = _e465.xyz;
            let _e505 = fma((_e461.xyz - _e502), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e487), _e487), fma(-2.0078433f, step(1.0039216f, _e492), _e492), fma(-2.0078433f, step(1.0039216f, _e497), _e497), _e484).xyz, _e502);
            let _e507 = fma(_e484, _e461.w, 0f);
            let _e510 = fma(2.0078433f, step(_e505.x, -0.50392157f), _e505.x);
            let _e516 = fma(2.0078433f, step(_e505.y, -0.50392157f), _e505.y);
            let _e522 = fma(2.0078433f, step(_e505.z, -0.50392157f), _e505.z);
            let _e527 = fma(2.0078433f, step(_e507, -0.50392157f), _e507);
            let _e530 = clamp(fma(-2.0078433f, step(1.5039216f, _e527), _e527), 0f, 1f);
            let _e536 = global.member[_e72].member_5[3i];
            if (clamp(_e484, 0f, 1f) < _e536) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e538 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e510), _e510), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e516), _e516), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e522), _e522), 0f, 1f), _e530);
            let _e548 = vec4<f32>(_e538.x, _e538.y, _e538.z, 0f);
            let _e552 = global_3.member[_e64].member_4;
            phi_11528_ = _e548;
            if (_e552 > 0u) {
                let _e573 = (f32(((_e552 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e548, vec4<f32>((f32(((_e552 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e552 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e552 >> u32(8u)) & 255u)) * 0.003921569f), _e573), vec4(_e573));
            }
            let _e578 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e530);
            phi_11530_ = _e578;
            phi_11531_ = true;
            break;
        }
    }
    let _e580 = phi_11529_;
    let _e582 = phi_11530_;
    let _e584 = phi_11531_;
    if !(_e584) {
        discard;
    }
    global_12 = _e582;
    global_13 = _e580;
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
