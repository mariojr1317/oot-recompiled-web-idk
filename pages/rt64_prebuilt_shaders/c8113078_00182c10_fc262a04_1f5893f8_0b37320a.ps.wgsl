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

    let _e64 = global_8;
    let _e65 = global_9;
    let _e66 = global_10;
    let _e67 = global_11;
    switch i32(0u) {
        default: {
            let _e70 = dpdx(_e65);
            let _e71 = dpdy(_e65);
            let _e75 = global_3.member[_e67].member;
            if (_e64.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e80 = global_3.member[_e67].member_2;
            let _e84 = global_1.member[_e80].member_7;
            let _e88 = global_1.member[_e80].member_8;
            let _e92 = global_1.member[_e80].member_9;
            let _e96 = global_1.member[_e80].member_10;
            let _e97 = global_3.member[_e67].member_2;
            let _e101 = global_2.member[_e97].member;
            let _e105 = global_2.member[_e97].member_1;
            let _e109 = global_2.member[_e97].member_4;
            let _e113 = global_2.member[_e97].member_6;
            switch i32(0u) {
                default: {
                    let _e117 = (_e65 * 1f);
                    let _e119 = (_e117 * vec2<f32>(_e84, _e88));
                    phi_3800_ = _e119;
                    local_2 = _e117;
                    if !(((_e113 & 2u) != 0u)) {
                        phi_3800_ = (round((_e119 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e125 = phi_3800_;
                    phi_3806_ = _e125;
                    if ((_e113 & 32u) != 0u) {
                        phi_3806_ = (_e125 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e130 = phi_3806_;
                    let _e134 = fma(_e130, _e105, ((vec2<f32>(_e92, _e96) * _e101) * vec2<f32>(-0.25f, -0.25f)));
                    let _e136 = ((_e113 & 16u) != 0u);
                    if _e136 {
                        let _e137 = _e109.xy;
                        let _e139 = (_e137 / _e105);
                        let _e142 = textureSampleGrad(global_4, global_6, (_e134 / _e137), (_e70 / _e139), (_e71 / _e139));
                        phi_6595_ = _e142;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e145 = phi_3923_;
                        let _e147 = phi_3925_;
                        let _e149 = phi_3927_;
                        local = _e147;
                        local_1 = _e145;
                        local_5 = _e147;
                        if (_e149 < select(1u, 2u, _e136)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e153 = vec2<i32>(floor(_e134));
                            let _e155 = vec2<i32>(_e109.xy);
                            let _e156 = (vec2<i32>(2i, 1i) * _e155);
                            let _e159 = (((_e153 % _e156) + _e156) % _e156);
                            let _e161 = (_e156 - vec2<i32>(1i, 1i));
                            let _e167 = (_e155.y - 1i);
                            let _e169 = (_e153 + vec2<i32>(0i, 1i));
                            let _e172 = (((_e169 % _e156) + _e156) % _e156);
                            let _e179 = (_e153 + vec2<i32>(1i, 0i));
                            let _e182 = (((_e179 % _e156) + _e156) % _e156);
                            let _e189 = (_e153 + vec2<i32>(1i, 1i));
                            let _e192 = (((_e189 % _e156) + _e156) % _e156);
                            let _e201 = textureLoad(global_4, vec3<i32>(select((_e161 - _e159), _e159, (_e159 < _e155)).x, clamp(_e153.y, 0i, _e167), 0i).xy, 0i);
                            let _e204 = textureLoad(global_4, vec3<i32>(select((_e161 - _e172), _e172, (_e172 < _e155)).x, clamp(_e169.y, 0i, _e167), 0i).xy, 0i);
                            let _e207 = textureLoad(global_4, vec3<i32>(select((_e161 - _e182), _e182, (_e182 < _e155)).x, clamp(_e179.y, 0i, _e167), 0i).xy, 0i);
                            let _e210 = textureLoad(global_4, vec3<i32>(select((_e161 - _e192), _e192, (_e192 < _e155)).x, clamp(_e189.y, 0i, _e167), 0i).xy, 0i);
                            let _e212 = (_e134 - vec2<f32>(_e153));
                            let _e230 = mix((mix(_e201, _e207, vec4(_e212.x)) + ((_e204 - _e201) * _e212.y)), (mix(_e210, _e204, vec4((1f - _e212.x))) + ((_e207 - _e210) * (1f - _e212.y))), vec4(step(1f, (_e212.x + _e212.y))));
                            let _e231 = vec4((_e149 == 0u));
                            phi_3923_ = select(_e230, _e145, _e231);
                            phi_3925_ = select(_e147, _e230, _e231);
                            phi_3927_ = (_e149 + 1u);
                        }
                    }
                    if !(_e136) {
                        let _e591 = local_5;
                        phi_6579_ = _e591;
                    } else {
                        let _e239 = local;
                        let _e241 = local_1;
                        phi_6579_ = mix(_e239, _e241, vec4(fract(f32())));
                    }
                    let _e244 = phi_6579_;
                    phi_6594_ = _e244;
                    if ((_e113 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e244.x, _e244.y, _e244.z, select(0f, 1f, ((i32((round((_e244.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e261 = phi_6594_;
                    phi_6595_ = _e261;
                    break;
                }
            }
            let _e263 = phi_6595_;
            let _e264 = global_3.member[_e67].member_2;
            let _e265 = (_e264 + 1u);
            let _e269 = global_1.member[_e265].member_7;
            let _e273 = global_1.member[_e265].member_8;
            let _e277 = global_1.member[_e265].member_9;
            let _e281 = global_1.member[_e265].member_10;
            let _e282 = global_3.member[_e67].member_2;
            let _e283 = (_e282 + 1u);
            let _e287 = global_2.member[_e283].member;
            let _e291 = global_2.member[_e283].member_1;
            let _e295 = global_2.member[_e283].member_4;
            let _e299 = global_2.member[_e283].member_6;
            switch i32(0u) {
                default: {
                    let _e305 = local_2;
                    let _e306 = (_e305 * vec2<f32>(_e269, _e273));
                    phi_6695_ = _e306;
                    if !(((_e299 & 2u) != 0u)) {
                        phi_6695_ = (round((_e306 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e312 = phi_6695_;
                    phi_6708_ = _e312;
                    if ((_e299 & 32u) != 0u) {
                        phi_6708_ = (_e312 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e317 = phi_6708_;
                    let _e321 = fma(_e317, _e291, ((vec2<f32>(_e277, _e281) * _e287) * vec2<f32>(-0.25f, -0.25f)));
                    let _e323 = ((_e299 & 16u) != 0u);
                    if _e323 {
                        let _e324 = _e295.xy;
                        let _e326 = (_e324 / _e291);
                        let _e329 = textureSampleGrad(global_5, global_7, (_e321 / _e324), (_e70 / _e326), (_e71 / _e326));
                        phi_9496_ = _e329;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e332 = phi_6824_;
                        let _e334 = phi_6826_;
                        let _e336 = phi_6828_;
                        local_3 = _e334;
                        local_4 = _e332;
                        local_6 = _e334;
                        if (_e336 < select(1u, 2u, _e323)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e340 = vec2<i32>(floor(_e321));
                            let _e342 = vec2<i32>(_e295.xy);
                            let _e343 = (vec2<i32>(2i, 1i) * _e342);
                            let _e346 = (((_e340 % _e343) + _e343) % _e343);
                            let _e348 = (_e343 - vec2<i32>(1i, 1i));
                            let _e354 = (_e342.y - 1i);
                            let _e356 = (_e340 + vec2<i32>(0i, 1i));
                            let _e359 = (((_e356 % _e343) + _e343) % _e343);
                            let _e366 = (_e340 + vec2<i32>(1i, 0i));
                            let _e369 = (((_e366 % _e343) + _e343) % _e343);
                            let _e376 = (_e340 + vec2<i32>(1i, 1i));
                            let _e379 = (((_e376 % _e343) + _e343) % _e343);
                            let _e388 = textureLoad(global_5, vec3<i32>(select((_e348 - _e346), _e346, (_e346 < _e342)).x, clamp(_e340.y, 0i, _e354), 0i).xy, 0i);
                            let _e391 = textureLoad(global_5, vec3<i32>(select((_e348 - _e359), _e359, (_e359 < _e342)).x, clamp(_e356.y, 0i, _e354), 0i).xy, 0i);
                            let _e394 = textureLoad(global_5, vec3<i32>(select((_e348 - _e369), _e369, (_e369 < _e342)).x, clamp(_e366.y, 0i, _e354), 0i).xy, 0i);
                            let _e397 = textureLoad(global_5, vec3<i32>(select((_e348 - _e379), _e379, (_e379 < _e342)).x, clamp(_e376.y, 0i, _e354), 0i).xy, 0i);
                            let _e399 = (_e321 - vec2<f32>(_e340));
                            let _e417 = mix((mix(_e388, _e394, vec4(_e399.x)) + ((_e391 - _e388) * _e399.y)), (mix(_e397, _e391, vec4((1f - _e399.x))) + ((_e394 - _e397) * (1f - _e399.y))), vec4(step(1f, (_e399.x + _e399.y))));
                            let _e418 = vec4((_e336 == 0u));
                            phi_6824_ = select(_e417, _e332, _e418);
                            phi_6826_ = select(_e334, _e417, _e418);
                            phi_6828_ = (_e336 + 1u);
                        }
                    }
                    if !(_e323) {
                        let _e604 = local_6;
                        phi_9480_ = _e604;
                    } else {
                        let _e426 = local_3;
                        let _e428 = local_4;
                        phi_9480_ = mix(_e426, _e428, vec4(fract(f32())));
                    }
                    let _e431 = phi_9480_;
                    phi_9495_ = _e431;
                    if ((_e299 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e431.x, _e431.y, _e431.z, select(0f, 1f, ((i32((round((_e431.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e448 = phi_9495_;
                    phi_9496_ = _e448;
                    break;
                }
            }
            let _e450 = phi_9496_;
            let _e454 = global.member[_e75].member_3;
            let _e459 = global.member[_e75].member_1[0i];
            let _e461 = _e263.xyz;
            let _e465 = fma((_e450.xyz - _e461), vec3(_e454.w), _e461);
            let _e469 = fma((_e450.w - _e263.w), _e454.w, _e263.w);
            let _e471 = fma(2.0078433f, step(_e469, -0.50392157f), _e469);
            let _e473 = fma(-2.0078433f, step(1.5039216f, _e471), _e471);
            let _e476 = fma(2.0078433f, step(_e465.x, -0.50392157f), _e465.x);
            let _e481 = fma(2.0078433f, step(_e465.y, -0.50392157f), _e465.y);
            let _e486 = fma(2.0078433f, step(_e465.z, -0.50392157f), _e465.z);
            let _e492 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e476), _e476), fma(-2.0078433f, step(1.5039216f, _e481), _e481), fma(-2.0078433f, step(1.5039216f, _e486), _e486), _e473).xyz, _e66.xyz, vec3<f32>(0f, 0f, 0f));
            let _e493 = fma(_e263.w, _e459, _e473);
            let _e496 = fma(2.0078433f, step(_e492.x, -0.50392157f), _e492.x);
            let _e502 = fma(2.0078433f, step(_e492.y, -0.50392157f), _e492.y);
            let _e508 = fma(2.0078433f, step(_e492.z, -0.50392157f), _e492.z);
            let _e513 = fma(2.0078433f, step(_e493, -0.50392157f), _e493);
            let _e518 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e513), _e513), 0f, 1f));
            if (_e518 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e523 = global.member[_e75].member_4;
            let _e534 = ((((_e523.xyz * _e66.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e496), _e496), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e502), _e502), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e508), _e508), 0f, 1f), _e513).xyz * (1f - _e66.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e538 = vec4<f32>(_e534.x, _e534.y, _e534.z, 1f);
            let _e544 = vec4<f32>(_e538.x, _e538.y, _e538.z, min(_e518, 0.02745098f));
            let _e548 = global_3.member[_e67].member_4;
            phi_11528_ = _e544;
            if (_e548 > 0u) {
                let _e569 = (f32(((_e548 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e544, vec4<f32>((f32(((_e548 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e548 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e548 >> u32(8u)) & 255u)) * 0.003921569f), _e569), vec4(_e569));
            }
            let _e574 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e574;
            phi_11531_ = true;
            break;
        }
    }
    let _e576 = phi_11529_;
    let _e578 = phi_11530_;
    let _e580 = phi_11531_;
    if !(_e580) {
        discard;
    }
    global_12 = _e578;
    global_13 = _e576;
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
