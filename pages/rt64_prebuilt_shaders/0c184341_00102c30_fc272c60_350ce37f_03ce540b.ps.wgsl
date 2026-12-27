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

struct type_30 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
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
@group(3) @binding(0)
var<uniform> global_8: type_30;
var<private> global_9: vec4<f32>;
var<private> global_10: vec2<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: u32;
var<private> global_13: vec4<f32>;
var<private> global_14: vec4<f32>;

fn function_() {
    var phi_672_: vec2<f32>;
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
    var phi_6695_: vec2<f32>;
    var phi_6708_: vec2<f32>;
    var phi_6824_: vec4<f32>;
    var phi_6826_: vec4<f32>;
    var phi_6828_: u32;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var phi_9480_: vec4<f32>;
    var phi_9495_: vec4<f32>;
    var phi_9496_: vec4<f32>;
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_4: vec4<f32>;
    var local_5: vec4<f32>;

    let _e66 = global_9;
    let _e67 = global_10;
    let _e68 = global_12;
    switch i32(0u) {
        default: {
            let _e71 = dpdx(_e67);
            let _e72 = dpdy(_e67);
            let _e76 = global_3.member[_e68].member;
            if (_e66.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e81 = global_8.member_1;
            let _e82 = _e81.yy;
            let _e84 = global_8.member_2;
            let _e85 = vec2<f32>(_e84, 0f);
            let _e86 = (floor(_e66.xy) + _e85);
            let _e90 = fma(-(floor((_e86 / _e82))), _e82, _e86);
            let _e95 = (select(_e90, (_e90 - _e82), (_e90 > (_e82 - vec2<f32>(0.015625f, 0.015625f)))) - _e85);
            let _e104 = vec2<f32>(_e71.x, _e72.y);
            let _e109 = fma(-(min(_e104, vec2<f32>(0f, 0f))), _e82, _e67);
            let _e113 = global_3.member[_e68].member_5;
            let _e117 = global_3.member[_e68].member_6;
            let _e121 = global_3.member[_e68].member_7;
            let _e125 = global_3.member[_e68].member_8;
            let _e126 = vec2<f32>(_e121, _e125);
            phi_672_ = fma(-((vec2<f32>((_e95.x + _e84), _e95.y) % _e82)), _e104, _e67);
            if any((_e126 != vec2<f32>(0f, 0f))) {
                let _e129 = vec2<f32>(_e113, _e117);
                phi_672_ = fma(floor((((_e67 + ((_e71 + _e72) * 0.5f)) - _e129) / (_e126 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e126 == vec2<f32>(0f, 0f)))))), _e126, _e129);
            }
            let _e141 = phi_672_;
            let _e145 = global_3.member[_e68].member_2;
            let _e149 = global_1.member[_e145].member_7;
            let _e153 = global_1.member[_e145].member_8;
            let _e157 = global_1.member[_e145].member_9;
            let _e161 = global_1.member[_e145].member_10;
            let _e162 = global_3.member[_e68].member_2;
            let _e166 = global_2.member[_e162].member;
            let _e170 = global_2.member[_e162].member_1;
            let _e174 = global_2.member[_e162].member_4;
            let _e178 = global_2.member[_e162].member_6;
            let _e180 = ((_e178 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e186 = ((select(_e141, _e109, vec2(_e180)) * 1f) * vec2<f32>(_e149, _e153));
                    phi_3800_ = _e186;
                    if !(_e180) {
                        phi_3800_ = (round((_e186 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e192 = phi_3800_;
                    phi_3806_ = _e192;
                    if ((_e178 & 32u) != 0u) {
                        phi_3806_ = (_e192 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e197 = phi_3806_;
                    let _e201 = fma(_e197, _e170, ((vec2<f32>(_e157, _e161) * _e166) * vec2<f32>(-0.25f, -0.25f)));
                    let _e203 = ((_e178 & 16u) != 0u);
                    if _e203 {
                        let _e204 = _e174.xy;
                        let _e206 = (_e204 / _e170);
                        let _e209 = textureSampleGrad(global_4, global_6, (_e201 / _e204), (_e71 / _e206), (_e72 / _e206));
                        phi_6595_ = _e209;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e212 = phi_3923_;
                        let _e214 = phi_3925_;
                        let _e216 = phi_3927_;
                        local = _e214;
                        local_1 = _e212;
                        local_4 = _e214;
                        if (_e216 < select(1u, 2u, _e203)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e220 = vec2<i32>(floor(_e201));
                            let _e222 = vec2<i32>(_e174.xy);
                            let _e225 = (_e222.x - 1i);
                            let _e229 = (_e222.y - 1i);
                            let _e231 = (_e220 + vec2<i32>(0i, 1i));
                            let _e236 = (_e220 + vec2<i32>(1i, 0i));
                            let _e241 = (_e220 + vec2<i32>(1i, 1i));
                            let _e248 = textureLoad(global_4, vec3<i32>(clamp(_e220.x, 0i, _e225), clamp(_e220.y, 0i, _e229), 0i).xy, 0i);
                            let _e251 = textureLoad(global_4, vec3<i32>(clamp(_e231.x, 0i, _e225), clamp(_e231.y, 0i, _e229), 0i).xy, 0i);
                            let _e254 = textureLoad(global_4, vec3<i32>(clamp(_e236.x, 0i, _e225), clamp(_e236.y, 0i, _e229), 0i).xy, 0i);
                            let _e257 = textureLoad(global_4, vec3<i32>(clamp(_e241.x, 0i, _e225), clamp(_e241.y, 0i, _e229), 0i).xy, 0i);
                            let _e259 = (_e201 - vec2<f32>(_e220));
                            let _e277 = mix((mix(_e248, _e254, vec4(_e259.x)) + ((_e251 - _e248) * _e259.y)), (mix(_e257, _e251, vec4((1f - _e259.x))) + ((_e254 - _e257) * (1f - _e259.y))), vec4(step(1f, (_e259.x + _e259.y))));
                            let _e278 = vec4((_e216 == 0u));
                            phi_3923_ = select(_e277, _e212, _e278);
                            phi_3925_ = select(_e214, _e277, _e278);
                            phi_3927_ = (_e216 + 1u);
                        }
                    }
                    if !(_e203) {
                        let _e636 = local_4;
                        phi_6579_ = _e636;
                    } else {
                        let _e286 = local;
                        let _e288 = local_1;
                        phi_6579_ = mix(_e286, _e288, vec4(fract(f32())));
                    }
                    let _e291 = phi_6579_;
                    phi_6594_ = _e291;
                    if ((_e178 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e291.x, _e291.y, _e291.z, select(0f, 1f, ((i32((round((_e291.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e308 = phi_6594_;
                    phi_6595_ = _e308;
                    break;
                }
            }
            let _e310 = phi_6595_;
            let _e311 = global_3.member[_e68].member_2;
            let _e312 = (_e311 + 1u);
            let _e316 = global_1.member[_e312].member_7;
            let _e320 = global_1.member[_e312].member_8;
            let _e324 = global_1.member[_e312].member_9;
            let _e328 = global_1.member[_e312].member_10;
            let _e329 = global_3.member[_e68].member_2;
            let _e330 = (_e329 + 1u);
            let _e334 = global_2.member[_e330].member;
            let _e338 = global_2.member[_e330].member_1;
            let _e342 = global_2.member[_e330].member_4;
            let _e346 = global_2.member[_e330].member_6;
            let _e348 = ((_e346 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e354 = ((select(_e141, _e109, vec2(_e348)) * 1f) * vec2<f32>(_e316, _e320));
                    phi_6695_ = _e354;
                    if !(_e348) {
                        phi_6695_ = (round((_e354 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e360 = phi_6695_;
                    phi_6708_ = _e360;
                    if ((_e346 & 32u) != 0u) {
                        phi_6708_ = (_e360 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e365 = phi_6708_;
                    let _e369 = fma(_e365, _e338, ((vec2<f32>(_e324, _e328) * _e334) * vec2<f32>(-0.25f, -0.25f)));
                    let _e371 = ((_e346 & 16u) != 0u);
                    if _e371 {
                        let _e372 = _e342.xy;
                        let _e374 = (_e372 / _e338);
                        let _e377 = textureSampleGrad(global_5, global_7, (_e369 / _e372), (_e71 / _e374), (_e72 / _e374));
                        phi_9496_ = _e377;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e380 = phi_6824_;
                        let _e382 = phi_6826_;
                        let _e384 = phi_6828_;
                        local_2 = _e382;
                        local_3 = _e380;
                        local_5 = _e382;
                        if (_e384 < select(1u, 2u, _e371)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e388 = vec2<i32>(floor(_e369));
                            let _e390 = vec2<i32>(_e342.xy);
                            let _e391 = (vec2<i32>(1i, 1i) * _e390);
                            let _e394 = (((_e388 % _e391) + _e391) % _e391);
                            let _e396 = (_e391 - vec2<i32>(1i, 1i));
                            let _e401 = (_e390.x - 1i);
                            let _e404 = (_e388 + vec2<i32>(0i, 1i));
                            let _e407 = (((_e404 % _e391) + _e391) % _e391);
                            let _e414 = (_e388 + vec2<i32>(1i, 0i));
                            let _e417 = (((_e414 % _e391) + _e391) % _e391);
                            let _e424 = (_e388 + vec2<i32>(1i, 1i));
                            let _e427 = (((_e424 % _e391) + _e391) % _e391);
                            let _e436 = textureLoad(global_5, vec3<i32>(clamp(_e388.x, 0i, _e401), select((_e396 - _e394), _e394, (_e394 < _e390)).y, 0i).xy, 0i);
                            let _e439 = textureLoad(global_5, vec3<i32>(clamp(_e404.x, 0i, _e401), select((_e396 - _e407), _e407, (_e407 < _e390)).y, 0i).xy, 0i);
                            let _e442 = textureLoad(global_5, vec3<i32>(clamp(_e414.x, 0i, _e401), select((_e396 - _e417), _e417, (_e417 < _e390)).y, 0i).xy, 0i);
                            let _e445 = textureLoad(global_5, vec3<i32>(clamp(_e424.x, 0i, _e401), select((_e396 - _e427), _e427, (_e427 < _e390)).y, 0i).xy, 0i);
                            let _e447 = (_e369 - vec2<f32>(_e388));
                            let _e465 = mix((mix(_e436, _e442, vec4(_e447.x)) + ((_e439 - _e436) * _e447.y)), (mix(_e445, _e439, vec4((1f - _e447.x))) + ((_e442 - _e445) * (1f - _e447.y))), vec4(step(1f, (_e447.x + _e447.y))));
                            let _e466 = vec4((_e384 == 0u));
                            phi_6824_ = select(_e465, _e380, _e466);
                            phi_6826_ = select(_e382, _e465, _e466);
                            phi_6828_ = (_e384 + 1u);
                        }
                    }
                    if !(_e371) {
                        let _e648 = local_5;
                        phi_9480_ = _e648;
                    } else {
                        let _e474 = local_2;
                        let _e476 = local_3;
                        phi_9480_ = mix(_e474, _e476, vec4(fract(f32())));
                    }
                    let _e479 = phi_9480_;
                    phi_9495_ = _e479;
                    if ((_e346 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e479.x, _e479.y, _e479.z, select(0f, 1f, ((i32((round((_e479.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e496 = phi_9495_;
                    phi_9496_ = _e496;
                    break;
                }
            }
            let _e498 = phi_9496_;
            let _e502 = global.member[_e76].member;
            let _e506 = global.member[_e76].member_3;
            let _e511 = global.member[_e76].member_1[0i];
            let _e513 = _e502.xyz;
            let _e517 = fma((_e498.xyz - _e513), vec3(_e511), _e310.xyz);
            let _e521 = fma((_e498.w - 1f), _e511, _e310.w);
            let _e523 = fma(2.0078433f, step(_e521, -0.50392157f), _e521);
            let _e525 = fma(-2.0078433f, step(1.5039216f, _e523), _e523);
            let _e528 = fma(2.0078433f, step(_e517.x, -1.0039216f), _e517.x);
            let _e533 = fma(2.0078433f, step(_e517.y, -1.0039216f), _e517.y);
            let _e538 = fma(2.0078433f, step(_e517.z, -1.0039216f), _e517.z);
            let _e542 = _e506.xyz;
            let _e545 = fma((_e513 - _e542), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e528), _e528), fma(-2.0078433f, step(1.0039216f, _e533), _e533), fma(-2.0078433f, step(1.0039216f, _e538), _e538), _e525).xyz, _e542);
            let _e547 = fma(_e525, _e502.w, 0f);
            let _e550 = fma(2.0078433f, step(_e545.x, -0.50392157f), _e545.x);
            let _e556 = fma(2.0078433f, step(_e545.y, -0.50392157f), _e545.y);
            let _e562 = fma(2.0078433f, step(_e545.z, -0.50392157f), _e545.z);
            let _e567 = fma(2.0078433f, step(_e547, -0.50392157f), _e547);
            let _e570 = clamp(fma(-2.0078433f, step(1.5039216f, _e567), _e567), 0f, 1f);
            let _e576 = global.member[_e76].member_5[3i];
            if (clamp(_e525, 0f, 1f) < _e576) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e578 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e550), _e550), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e556), _e556), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e562), _e562), 0f, 1f), _e570);
            let _e588 = vec4<f32>(_e578.x, _e578.y, _e578.z, 0f);
            let _e592 = global_3.member[_e68].member_4;
            phi_11528_ = _e588;
            if (_e592 > 0u) {
                let _e613 = (f32(((_e592 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e588, vec4<f32>((f32(((_e592 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e592 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e592 >> u32(8u)) & 255u)) * 0.003921569f), _e613), vec4(_e613));
            }
            let _e618 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e570);
            phi_11530_ = _e618;
            phi_11531_ = true;
            break;
        }
    }
    let _e620 = phi_11529_;
    let _e622 = phi_11530_;
    let _e624 = phi_11531_;
    if !(_e624) {
        discard;
    }
    global_13 = _e622;
    global_14 = _e620;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_9 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    function_();
    let _e10 = global_13;
    let _e11 = global_14;
    return FragmentOutput(_e10, _e11);
}
