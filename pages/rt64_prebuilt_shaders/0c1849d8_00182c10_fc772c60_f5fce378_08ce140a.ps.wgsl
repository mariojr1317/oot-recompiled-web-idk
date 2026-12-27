enable dual_source_blending;

struct type_8 {
    member: u32,
    member_1: u32,
    member_2: f32,
}

struct type_12 {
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

struct type_14 {
    member: array<type_12>,
}

struct type_16 {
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

struct type_18 {
    member: array<type_16>,
}

struct type_22 {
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

struct type_24 {
    member: array<type_22>,
}

struct type_26 {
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

struct type_28 {
    member: array<type_26>,
}

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
}

@group(0) @binding(1)
var<uniform> global: type_8;
@group(0) @binding(2)
var<storage> global_1: type_14;
@group(0) @binding(3)
var<storage> global_2: type_18;
@group(0) @binding(4)
var<storage> global_3: type_24;
@group(0) @binding(5)
var<storage> global_4: type_28;
@group(1) @binding(0)
var global_5: texture_2d<f32>;
@group(1) @binding(1)
var global_6: texture_2d<f32>;
@group(1) @binding(8)
var global_7: sampler;
@group(1) @binding(9)
var global_8: sampler;
var<private> global_9: vec4<f32>;
var<private> global_10: vec2<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: u32;
var<private> global_13: vec4<f32>;
var<private> global_14: vec4<f32>;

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

    let _e88 = global_9;
    let _e89 = global_10;
    let _e90 = global_12;
    switch i32(0u) {
        default: {
            let _e93 = dpdx(_e89);
            let _e94 = dpdy(_e89);
            let _e98 = global_4.member[_e90].member;
            let _e101 = vec2<i32>(floor(_e88.xy));
            let _e103 = global.member;
            let _e109 = ((_e98 * bitcast<u32>(_e101.y)) * bitcast<u32>(_e101.x));
            let _e119 = (_e103 + ((((_e109 << u32(4u)) + 2738958700u) ^ (_e109 + 2654435769u)) ^ ((_e109 >> u32(5u)) + 3355524772u)));
            let _e129 = (_e109 + ((((_e119 << u32(4u)) + 2911926141u) ^ (_e119 + 2654435769u)) ^ ((_e119 >> u32(5u)) + 2123724318u)));
            let _e139 = (_e119 + ((((_e129 << u32(4u)) + 2738958700u) ^ (_e129 + 1013904242u)) ^ ((_e129 >> u32(5u)) + 3355524772u)));
            let _e149 = (_e129 + ((((_e139 << u32(4u)) + 2911926141u) ^ (_e139 + 1013904242u)) ^ ((_e139 >> u32(5u)) + 2123724318u)));
            let _e159 = (_e139 + ((((_e149 << u32(4u)) + 2738958700u) ^ (_e149 + 3668340011u)) ^ ((_e149 >> u32(5u)) + 3355524772u)));
            let _e169 = (_e149 + ((((_e159 << u32(4u)) + 2911926141u) ^ (_e159 + 3668340011u)) ^ ((_e159 >> u32(5u)) + 2123724318u)));
            let _e179 = (_e159 + ((((_e169 << u32(4u)) + 2738958700u) ^ (_e169 + 2027808484u)) ^ ((_e169 >> u32(5u)) + 3355524772u)));
            let _e189 = (_e169 + ((((_e179 << u32(4u)) + 2911926141u) ^ (_e179 + 2027808484u)) ^ ((_e179 >> u32(5u)) + 2123724318u)));
            let _e199 = (_e179 + ((((_e189 << u32(4u)) + 2738958700u) ^ (_e189 + 387276957u)) ^ ((_e189 >> u32(5u)) + 3355524772u)));
            let _e209 = (_e189 + ((((_e199 << u32(4u)) + 2911926141u) ^ (_e199 + 387276957u)) ^ ((_e199 >> u32(5u)) + 2123724318u)));
            let _e219 = (_e199 + ((((_e209 << u32(4u)) + 2738958700u) ^ (_e209 + 3041712726u)) ^ ((_e209 >> u32(5u)) + 3355524772u)));
            let _e229 = (_e209 + ((((_e219 << u32(4u)) + 2911926141u) ^ (_e219 + 3041712726u)) ^ ((_e219 >> u32(5u)) + 2123724318u)));
            let _e239 = (_e219 + ((((_e229 << u32(4u)) + 2738958700u) ^ (_e229 + 1401181199u)) ^ ((_e229 >> u32(5u)) + 3355524772u)));
            let _e249 = (_e229 + ((((_e239 << u32(4u)) + 2911926141u) ^ (_e239 + 1401181199u)) ^ ((_e239 >> u32(5u)) + 2123724318u)));
            let _e259 = (_e239 + ((((_e249 << u32(4u)) + 2738958700u) ^ (_e249 + 4055616968u)) ^ ((_e249 >> u32(5u)) + 3355524772u)));
            let _e269 = (_e249 + ((((_e259 << u32(4u)) + 2911926141u) ^ (_e259 + 4055616968u)) ^ ((_e259 >> u32(5u)) + 2123724318u)));
            let _e279 = (_e259 + ((((_e269 << u32(4u)) + 2738958700u) ^ (_e269 + 2415085441u)) ^ ((_e269 >> u32(5u)) + 3355524772u)));
            let _e289 = (_e269 + ((((_e279 << u32(4u)) + 2911926141u) ^ (_e279 + 2415085441u)) ^ ((_e279 >> u32(5u)) + 2123724318u)));
            let _e299 = (_e279 + ((((_e289 << u32(4u)) + 2738958700u) ^ (_e289 + 774553914u)) ^ ((_e289 >> u32(5u)) + 3355524772u)));
            let _e309 = (_e289 + ((((_e299 << u32(4u)) + 2911926141u) ^ (_e299 + 774553914u)) ^ ((_e299 >> u32(5u)) + 2123724318u)));
            let _e319 = (_e299 + ((((_e309 << u32(4u)) + 2738958700u) ^ (_e309 + 3428989683u)) ^ ((_e309 >> u32(5u)) + 3355524772u)));
            let _e329 = (_e309 + ((((_e319 << u32(4u)) + 2911926141u) ^ (_e319 + 3428989683u)) ^ ((_e319 >> u32(5u)) + 2123724318u)));
            let _e339 = (_e319 + ((((_e329 << u32(4u)) + 2738958700u) ^ (_e329 + 1788458156u)) ^ ((_e329 >> u32(5u)) + 3355524772u)));
            let _e349 = (_e329 + ((((_e339 << u32(4u)) + 2911926141u) ^ (_e339 + 1788458156u)) ^ ((_e339 >> u32(5u)) + 2123724318u)));
            let _e359 = (_e339 + ((((_e349 << u32(4u)) + 2738958700u) ^ (_e349 + 147926629u)) ^ ((_e349 >> u32(5u)) + 3355524772u)));
            let _e369 = (_e349 + ((((_e359 << u32(4u)) + 2911926141u) ^ (_e359 + 147926629u)) ^ ((_e359 >> u32(5u)) + 2123724318u)));
            let _e379 = (_e359 + ((((_e369 << u32(4u)) + 2738958700u) ^ (_e369 + 2802362398u)) ^ ((_e369 >> u32(5u)) + 3355524772u)));
            let _e389 = (_e369 + ((((_e379 << u32(4u)) + 2911926141u) ^ (_e379 + 2802362398u)) ^ ((_e379 >> u32(5u)) + 2123724318u)));
            let _e399 = (_e379 + ((((_e389 << u32(4u)) + 2738958700u) ^ (_e389 + 1161830871u)) ^ ((_e389 >> u32(5u)) + 3355524772u)));
            let _e409 = (_e389 + ((((_e399 << u32(4u)) + 2911926141u) ^ (_e399 + 1161830871u)) ^ ((_e399 >> u32(5u)) + 2123724318u)));
            if (_e88.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e424 = global_4.member[_e90].member_2;
            let _e428 = global_2.member[_e424].member_7;
            let _e432 = global_2.member[_e424].member_8;
            let _e436 = global_2.member[_e424].member_9;
            let _e440 = global_2.member[_e424].member_10;
            let _e441 = global_4.member[_e90].member_2;
            let _e445 = global_3.member[_e441].member;
            let _e449 = global_3.member[_e441].member_1;
            let _e453 = global_3.member[_e441].member_4;
            let _e457 = global_3.member[_e441].member_6;
            switch i32(0u) {
                default: {
                    let _e461 = (_e89 * 1f);
                    let _e463 = (_e461 * vec2<f32>(_e428, _e432));
                    phi_3800_ = _e463;
                    local_2 = _e461;
                    if !(((_e457 & 2u) != 0u)) {
                        phi_3800_ = (round((_e463 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e469 = phi_3800_;
                    phi_3806_ = _e469;
                    if ((_e457 & 32u) != 0u) {
                        phi_3806_ = (_e469 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e474 = phi_3806_;
                    let _e478 = fma(_e474, _e449, ((vec2<f32>(_e436, _e440) * _e445) * vec2<f32>(-0.25f, -0.25f)));
                    let _e480 = ((_e457 & 16u) != 0u);
                    if _e480 {
                        let _e481 = _e453.xy;
                        let _e483 = (_e481 / _e449);
                        let _e486 = textureSampleGrad(global_5, global_7, (_e478 / _e481), (_e93 / _e483), (_e94 / _e483));
                        phi_6595_ = _e486;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e489 = phi_3923_;
                        let _e491 = phi_3925_;
                        let _e493 = phi_3927_;
                        local = _e491;
                        local_1 = _e489;
                        local_5 = _e491;
                        if (_e493 < select(1u, 2u, _e480)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e497 = vec2<i32>(floor(_e478));
                            let _e499 = vec2<i32>(_e453.xy);
                            let _e502 = (_e499.x - 1i);
                            let _e506 = (_e499.y - 1i);
                            let _e508 = (_e497 + vec2<i32>(0i, 1i));
                            let _e513 = (_e497 + vec2<i32>(1i, 0i));
                            let _e518 = (_e497 + vec2<i32>(1i, 1i));
                            let _e525 = textureLoad(global_5, vec3<i32>(clamp(_e497.x, 0i, _e502), clamp(_e497.y, 0i, _e506), 0i).xy, 0i);
                            let _e528 = textureLoad(global_5, vec3<i32>(clamp(_e508.x, 0i, _e502), clamp(_e508.y, 0i, _e506), 0i).xy, 0i);
                            let _e531 = textureLoad(global_5, vec3<i32>(clamp(_e513.x, 0i, _e502), clamp(_e513.y, 0i, _e506), 0i).xy, 0i);
                            let _e534 = textureLoad(global_5, vec3<i32>(clamp(_e518.x, 0i, _e502), clamp(_e518.y, 0i, _e506), 0i).xy, 0i);
                            let _e536 = (_e478 - vec2<f32>(_e497));
                            let _e554 = mix((mix(_e525, _e531, vec4(_e536.x)) + ((_e528 - _e525) * _e536.y)), (mix(_e534, _e528, vec4((1f - _e536.x))) + ((_e531 - _e534) * (1f - _e536.y))), vec4(step(1f, (_e536.x + _e536.y))));
                            let _e555 = vec4((_e493 == 0u));
                            phi_3923_ = select(_e554, _e489, _e555);
                            phi_3925_ = select(_e491, _e554, _e555);
                            phi_3927_ = (_e493 + 1u);
                        }
                    }
                    if !(_e480) {
                        let _e901 = local_5;
                        phi_6579_ = _e901;
                    } else {
                        let _e563 = local;
                        let _e565 = local_1;
                        phi_6579_ = mix(_e563, _e565, vec4(fract(f32())));
                    }
                    let _e568 = phi_6579_;
                    phi_6594_ = _e568;
                    if ((_e457 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e568.x, _e568.y, _e568.z, select(0f, 1f, ((i32((round((_e568.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e585 = phi_6594_;
                    phi_6595_ = _e585;
                    break;
                }
            }
            let _e587 = phi_6595_;
            let _e588 = global_4.member[_e90].member_2;
            let _e589 = (_e588 + 1u);
            let _e593 = global_2.member[_e589].member_7;
            let _e597 = global_2.member[_e589].member_8;
            let _e601 = global_2.member[_e589].member_9;
            let _e605 = global_2.member[_e589].member_10;
            let _e606 = global_4.member[_e90].member_2;
            let _e607 = (_e606 + 1u);
            let _e611 = global_3.member[_e607].member;
            let _e615 = global_3.member[_e607].member_1;
            let _e619 = global_3.member[_e607].member_4;
            let _e623 = global_3.member[_e607].member_6;
            switch i32(0u) {
                default: {
                    let _e629 = local_2;
                    let _e630 = (_e629 * vec2<f32>(_e593, _e597));
                    phi_6695_ = _e630;
                    if !(((_e623 & 2u) != 0u)) {
                        phi_6695_ = (round((_e630 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e636 = phi_6695_;
                    phi_6708_ = _e636;
                    if ((_e623 & 32u) != 0u) {
                        phi_6708_ = (_e636 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e641 = phi_6708_;
                    let _e645 = fma(_e641, _e615, ((vec2<f32>(_e601, _e605) * _e611) * vec2<f32>(-0.25f, -0.25f)));
                    let _e647 = ((_e623 & 16u) != 0u);
                    if _e647 {
                        let _e648 = _e619.xy;
                        let _e650 = (_e648 / _e615);
                        let _e653 = textureSampleGrad(global_6, global_8, (_e645 / _e648), (_e93 / _e650), (_e94 / _e650));
                        phi_9496_ = _e653;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e656 = phi_6824_;
                        let _e658 = phi_6826_;
                        let _e660 = phi_6828_;
                        local_3 = _e658;
                        local_4 = _e656;
                        local_6 = _e658;
                        if (_e660 < select(1u, 2u, _e647)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e664 = vec2<i32>(floor(_e645));
                            let _e666 = vec2<i32>(_e619.xy);
                            let _e667 = (vec2<i32>(1i, 1i) * _e666);
                            let _e670 = (((_e664 % _e667) + _e667) % _e667);
                            let _e672 = (_e667 - vec2<i32>(1i, 1i));
                            let _e674 = select((_e672 - _e670), _e670, (_e670 < _e666));
                            let _e678 = ((((_e664 + vec2<i32>(0i, 1i)) % _e667) + _e667) % _e667);
                            let _e681 = select((_e672 - _e678), _e678, (_e678 < _e666));
                            let _e685 = ((((_e664 + vec2<i32>(1i, 0i)) % _e667) + _e667) % _e667);
                            let _e688 = select((_e672 - _e685), _e685, (_e685 < _e666));
                            let _e692 = ((((_e664 + vec2<i32>(1i, 1i)) % _e667) + _e667) % _e667);
                            let _e695 = select((_e672 - _e692), _e692, (_e692 < _e666));
                            let _e700 = textureLoad(global_6, vec3<i32>(_e674.x, _e674.y, 0i).xy, 0i);
                            let _e705 = textureLoad(global_6, vec3<i32>(_e681.x, _e681.y, 0i).xy, 0i);
                            let _e710 = textureLoad(global_6, vec3<i32>(_e688.x, _e688.y, 0i).xy, 0i);
                            let _e715 = textureLoad(global_6, vec3<i32>(_e695.x, _e695.y, 0i).xy, 0i);
                            let _e717 = (_e645 - vec2<f32>(_e664));
                            let _e735 = mix((mix(_e700, _e710, vec4(_e717.x)) + ((_e705 - _e700) * _e717.y)), (mix(_e715, _e705, vec4((1f - _e717.x))) + ((_e710 - _e715) * (1f - _e717.y))), vec4(step(1f, (_e717.x + _e717.y))));
                            let _e736 = vec4((_e660 == 0u));
                            phi_6824_ = select(_e735, _e656, _e736);
                            phi_6826_ = select(_e658, _e735, _e736);
                            phi_6828_ = (_e660 + 1u);
                        }
                    }
                    if !(_e647) {
                        let _e914 = local_6;
                        phi_9480_ = _e914;
                    } else {
                        let _e744 = local_3;
                        let _e746 = local_4;
                        phi_9480_ = mix(_e744, _e746, vec4(fract(f32())));
                    }
                    let _e749 = phi_9480_;
                    phi_9495_ = _e749;
                    if ((_e623 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e749.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e766 = phi_9495_;
                    phi_9496_ = _e766;
                    break;
                }
            }
            let _e768 = phi_9496_;
            let _e772 = global_1.member[_e98].member;
            let _e776 = global_1.member[_e98].member_3;
            let _e781 = global_1.member[_e98].member_1[0i];
            let _e790 = fma(vec3((f32((((1664525u * (_e399 + ((((_e409 << u32(4u)) + 2738958700u) ^ (_e409 + 3816266640u)) ^ ((_e409 >> u32(5u)) + 3355524772u)))) + 1013904223u) & 16777215u)) * 0.000000059604645f)), vec3(_e781), _e587.xyz);
            let _e794 = fma((_e768.w - 1f), _e781, _e587.w);
            let _e796 = fma(2.0078433f, step(_e794, -0.50392157f), _e794);
            let _e798 = fma(-2.0078433f, step(1.5039216f, _e796), _e796);
            let _e801 = fma(2.0078433f, step(_e790.x, -1.0039216f), _e790.x);
            let _e806 = fma(2.0078433f, step(_e790.y, -1.0039216f), _e790.y);
            let _e811 = fma(2.0078433f, step(_e790.z, -1.0039216f), _e790.z);
            let _e816 = _e776.xyz;
            let _e819 = fma((_e772.xyz - _e816), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e801), _e801), fma(-2.0078433f, step(1.0039216f, _e806), _e806), fma(-2.0078433f, step(1.0039216f, _e811), _e811), _e798).xyz, _e816);
            let _e820 = fma(0f, 0f, _e798);
            let _e823 = fma(2.0078433f, step(_e819.x, -0.50392157f), _e819.x);
            let _e829 = fma(2.0078433f, step(_e819.y, -0.50392157f), _e819.y);
            let _e835 = fma(2.0078433f, step(_e819.z, -0.50392157f), _e819.z);
            let _e840 = fma(2.0078433f, step(_e820, -0.50392157f), _e820);
            let _e843 = clamp(fma(-2.0078433f, step(1.5039216f, _e840), _e840), 0f, 1f);
            let _e844 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e823), _e823), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e829), _e829), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e835), _e835), 0f, 1f), _e843);
            let _e854 = vec4<f32>(_e844.x, _e844.y, _e844.z, 0.03137255f);
            let _e858 = global_4.member[_e90].member_4;
            phi_11528_ = _e854;
            if (_e858 > 0u) {
                let _e879 = (f32(((_e858 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e854, vec4<f32>((f32(((_e858 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e858 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e858 >> u32(8u)) & 255u)) * 0.003921569f), _e879), vec4(_e879));
            }
            let _e884 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e843);
            phi_11530_ = _e884;
            phi_11531_ = true;
            break;
        }
    }
    let _e886 = phi_11529_;
    let _e888 = phi_11530_;
    let _e890 = phi_11531_;
    if !(_e890) {
        discard;
    }
    global_13 = _e888;
    global_14 = _e886;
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
