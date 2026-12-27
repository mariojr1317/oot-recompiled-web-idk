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

    let _e85 = global_9;
    let _e86 = global_10;
    let _e87 = global_12;
    switch i32(0u) {
        default: {
            let _e90 = dpdx(_e86);
            let _e91 = dpdy(_e86);
            let _e95 = global_4.member[_e87].member;
            let _e98 = vec2<i32>(floor(_e85.xy));
            let _e100 = global.member;
            let _e106 = ((_e95 * bitcast<u32>(_e98.y)) * bitcast<u32>(_e98.x));
            let _e116 = (_e100 + ((((_e106 << u32(4u)) + 2738958700u) ^ (_e106 + 2654435769u)) ^ ((_e106 >> u32(5u)) + 3355524772u)));
            let _e126 = (_e106 + ((((_e116 << u32(4u)) + 2911926141u) ^ (_e116 + 2654435769u)) ^ ((_e116 >> u32(5u)) + 2123724318u)));
            let _e136 = (_e116 + ((((_e126 << u32(4u)) + 2738958700u) ^ (_e126 + 1013904242u)) ^ ((_e126 >> u32(5u)) + 3355524772u)));
            let _e146 = (_e126 + ((((_e136 << u32(4u)) + 2911926141u) ^ (_e136 + 1013904242u)) ^ ((_e136 >> u32(5u)) + 2123724318u)));
            let _e156 = (_e136 + ((((_e146 << u32(4u)) + 2738958700u) ^ (_e146 + 3668340011u)) ^ ((_e146 >> u32(5u)) + 3355524772u)));
            let _e166 = (_e146 + ((((_e156 << u32(4u)) + 2911926141u) ^ (_e156 + 3668340011u)) ^ ((_e156 >> u32(5u)) + 2123724318u)));
            let _e176 = (_e156 + ((((_e166 << u32(4u)) + 2738958700u) ^ (_e166 + 2027808484u)) ^ ((_e166 >> u32(5u)) + 3355524772u)));
            let _e186 = (_e166 + ((((_e176 << u32(4u)) + 2911926141u) ^ (_e176 + 2027808484u)) ^ ((_e176 >> u32(5u)) + 2123724318u)));
            let _e196 = (_e176 + ((((_e186 << u32(4u)) + 2738958700u) ^ (_e186 + 387276957u)) ^ ((_e186 >> u32(5u)) + 3355524772u)));
            let _e206 = (_e186 + ((((_e196 << u32(4u)) + 2911926141u) ^ (_e196 + 387276957u)) ^ ((_e196 >> u32(5u)) + 2123724318u)));
            let _e216 = (_e196 + ((((_e206 << u32(4u)) + 2738958700u) ^ (_e206 + 3041712726u)) ^ ((_e206 >> u32(5u)) + 3355524772u)));
            let _e226 = (_e206 + ((((_e216 << u32(4u)) + 2911926141u) ^ (_e216 + 3041712726u)) ^ ((_e216 >> u32(5u)) + 2123724318u)));
            let _e236 = (_e216 + ((((_e226 << u32(4u)) + 2738958700u) ^ (_e226 + 1401181199u)) ^ ((_e226 >> u32(5u)) + 3355524772u)));
            let _e246 = (_e226 + ((((_e236 << u32(4u)) + 2911926141u) ^ (_e236 + 1401181199u)) ^ ((_e236 >> u32(5u)) + 2123724318u)));
            let _e256 = (_e236 + ((((_e246 << u32(4u)) + 2738958700u) ^ (_e246 + 4055616968u)) ^ ((_e246 >> u32(5u)) + 3355524772u)));
            let _e266 = (_e246 + ((((_e256 << u32(4u)) + 2911926141u) ^ (_e256 + 4055616968u)) ^ ((_e256 >> u32(5u)) + 2123724318u)));
            let _e276 = (_e256 + ((((_e266 << u32(4u)) + 2738958700u) ^ (_e266 + 2415085441u)) ^ ((_e266 >> u32(5u)) + 3355524772u)));
            let _e286 = (_e266 + ((((_e276 << u32(4u)) + 2911926141u) ^ (_e276 + 2415085441u)) ^ ((_e276 >> u32(5u)) + 2123724318u)));
            let _e296 = (_e276 + ((((_e286 << u32(4u)) + 2738958700u) ^ (_e286 + 774553914u)) ^ ((_e286 >> u32(5u)) + 3355524772u)));
            let _e306 = (_e286 + ((((_e296 << u32(4u)) + 2911926141u) ^ (_e296 + 774553914u)) ^ ((_e296 >> u32(5u)) + 2123724318u)));
            let _e316 = (_e296 + ((((_e306 << u32(4u)) + 2738958700u) ^ (_e306 + 3428989683u)) ^ ((_e306 >> u32(5u)) + 3355524772u)));
            let _e326 = (_e306 + ((((_e316 << u32(4u)) + 2911926141u) ^ (_e316 + 3428989683u)) ^ ((_e316 >> u32(5u)) + 2123724318u)));
            let _e336 = (_e316 + ((((_e326 << u32(4u)) + 2738958700u) ^ (_e326 + 1788458156u)) ^ ((_e326 >> u32(5u)) + 3355524772u)));
            let _e346 = (_e326 + ((((_e336 << u32(4u)) + 2911926141u) ^ (_e336 + 1788458156u)) ^ ((_e336 >> u32(5u)) + 2123724318u)));
            let _e356 = (_e336 + ((((_e346 << u32(4u)) + 2738958700u) ^ (_e346 + 147926629u)) ^ ((_e346 >> u32(5u)) + 3355524772u)));
            let _e366 = (_e346 + ((((_e356 << u32(4u)) + 2911926141u) ^ (_e356 + 147926629u)) ^ ((_e356 >> u32(5u)) + 2123724318u)));
            let _e376 = (_e356 + ((((_e366 << u32(4u)) + 2738958700u) ^ (_e366 + 2802362398u)) ^ ((_e366 >> u32(5u)) + 3355524772u)));
            let _e386 = (_e366 + ((((_e376 << u32(4u)) + 2911926141u) ^ (_e376 + 2802362398u)) ^ ((_e376 >> u32(5u)) + 2123724318u)));
            let _e396 = (_e376 + ((((_e386 << u32(4u)) + 2738958700u) ^ (_e386 + 1161830871u)) ^ ((_e386 >> u32(5u)) + 3355524772u)));
            let _e406 = (_e386 + ((((_e396 << u32(4u)) + 2911926141u) ^ (_e396 + 1161830871u)) ^ ((_e396 >> u32(5u)) + 2123724318u)));
            if (_e85.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e421 = global_4.member[_e87].member_2;
            let _e425 = global_2.member[_e421].member_7;
            let _e429 = global_2.member[_e421].member_8;
            let _e433 = global_2.member[_e421].member_9;
            let _e437 = global_2.member[_e421].member_10;
            let _e438 = global_4.member[_e87].member_2;
            let _e442 = global_3.member[_e438].member;
            let _e446 = global_3.member[_e438].member_1;
            let _e450 = global_3.member[_e438].member_4;
            let _e454 = global_3.member[_e438].member_6;
            switch i32(0u) {
                default: {
                    let _e458 = (_e86 * 1f);
                    let _e460 = (_e458 * vec2<f32>(_e425, _e429));
                    phi_3800_ = _e460;
                    local_2 = _e458;
                    if !(((_e454 & 2u) != 0u)) {
                        phi_3800_ = (round((_e460 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e466 = phi_3800_;
                    phi_3806_ = _e466;
                    if ((_e454 & 32u) != 0u) {
                        phi_3806_ = (_e466 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e471 = phi_3806_;
                    let _e475 = fma(_e471, _e446, ((vec2<f32>(_e433, _e437) * _e442) * vec2<f32>(-0.25f, -0.25f)));
                    let _e477 = ((_e454 & 16u) != 0u);
                    if _e477 {
                        let _e478 = _e450.xy;
                        let _e480 = (_e478 / _e446);
                        let _e483 = textureSampleGrad(global_5, global_7, (_e475 / _e478), (_e90 / _e480), (_e91 / _e480));
                        phi_6595_ = _e483;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e486 = phi_3923_;
                        let _e488 = phi_3925_;
                        let _e490 = phi_3927_;
                        local = _e488;
                        local_1 = _e486;
                        local_5 = _e488;
                        if (_e490 < select(1u, 2u, _e477)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e494 = vec2<i32>(floor(_e475));
                            let _e496 = vec2<i32>(_e450.xy);
                            let _e499 = (_e496.x - 1i);
                            let _e503 = (_e496.y - 1i);
                            let _e505 = (_e494 + vec2<i32>(0i, 1i));
                            let _e510 = (_e494 + vec2<i32>(1i, 0i));
                            let _e515 = (_e494 + vec2<i32>(1i, 1i));
                            let _e522 = textureLoad(global_5, vec3<i32>(clamp(_e494.x, 0i, _e499), clamp(_e494.y, 0i, _e503), 0i).xy, 0i);
                            let _e525 = textureLoad(global_5, vec3<i32>(clamp(_e505.x, 0i, _e499), clamp(_e505.y, 0i, _e503), 0i).xy, 0i);
                            let _e528 = textureLoad(global_5, vec3<i32>(clamp(_e510.x, 0i, _e499), clamp(_e510.y, 0i, _e503), 0i).xy, 0i);
                            let _e531 = textureLoad(global_5, vec3<i32>(clamp(_e515.x, 0i, _e499), clamp(_e515.y, 0i, _e503), 0i).xy, 0i);
                            let _e533 = (_e475 - vec2<f32>(_e494));
                            let _e551 = mix((mix(_e522, _e528, vec4(_e533.x)) + ((_e525 - _e522) * _e533.y)), (mix(_e531, _e525, vec4((1f - _e533.x))) + ((_e528 - _e531) * (1f - _e533.y))), vec4(step(1f, (_e533.x + _e533.y))));
                            let _e552 = vec4((_e490 == 0u));
                            phi_3923_ = select(_e551, _e486, _e552);
                            phi_3925_ = select(_e488, _e551, _e552);
                            phi_3927_ = (_e490 + 1u);
                        }
                    }
                    if !(_e477) {
                        let _e891 = local_5;
                        phi_6579_ = _e891;
                    } else {
                        let _e560 = local;
                        let _e562 = local_1;
                        phi_6579_ = mix(_e560, _e562, vec4(fract(f32())));
                    }
                    let _e565 = phi_6579_;
                    phi_6594_ = _e565;
                    if ((_e454 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e565.x, _e565.y, _e565.z, select(0f, 1f, ((i32((round((_e565.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e582 = phi_6594_;
                    phi_6595_ = _e582;
                    break;
                }
            }
            let _e584 = phi_6595_;
            let _e585 = global_4.member[_e87].member_2;
            let _e586 = (_e585 + 1u);
            let _e590 = global_2.member[_e586].member_7;
            let _e594 = global_2.member[_e586].member_8;
            let _e598 = global_2.member[_e586].member_9;
            let _e602 = global_2.member[_e586].member_10;
            let _e603 = global_4.member[_e87].member_2;
            let _e604 = (_e603 + 1u);
            let _e608 = global_3.member[_e604].member;
            let _e612 = global_3.member[_e604].member_1;
            let _e616 = global_3.member[_e604].member_4;
            let _e620 = global_3.member[_e604].member_6;
            switch i32(0u) {
                default: {
                    let _e626 = local_2;
                    let _e627 = (_e626 * vec2<f32>(_e590, _e594));
                    phi_6695_ = _e627;
                    if !(((_e620 & 2u) != 0u)) {
                        phi_6695_ = (round((_e627 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e633 = phi_6695_;
                    phi_6708_ = _e633;
                    if ((_e620 & 32u) != 0u) {
                        phi_6708_ = (_e633 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e638 = phi_6708_;
                    let _e642 = fma(_e638, _e612, ((vec2<f32>(_e598, _e602) * _e608) * vec2<f32>(-0.25f, -0.25f)));
                    let _e644 = ((_e620 & 16u) != 0u);
                    if _e644 {
                        let _e645 = _e616.xy;
                        let _e647 = (_e645 / _e612);
                        let _e650 = textureSampleGrad(global_6, global_8, (_e642 / _e645), (_e90 / _e647), (_e91 / _e647));
                        phi_9496_ = _e650;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e653 = phi_6824_;
                        let _e655 = phi_6826_;
                        let _e657 = phi_6828_;
                        local_3 = _e655;
                        local_4 = _e653;
                        local_6 = _e655;
                        if (_e657 < select(1u, 2u, _e644)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e661 = vec2<i32>(floor(_e642));
                            let _e663 = vec2<i32>(_e616.xy);
                            let _e664 = (vec2<i32>(1i, 1i) * _e663);
                            let _e667 = (((_e661 % _e664) + _e664) % _e664);
                            let _e669 = (_e664 - vec2<i32>(1i, 1i));
                            let _e671 = select((_e669 - _e667), _e667, (_e667 < _e663));
                            let _e675 = ((((_e661 + vec2<i32>(0i, 1i)) % _e664) + _e664) % _e664);
                            let _e678 = select((_e669 - _e675), _e675, (_e675 < _e663));
                            let _e682 = ((((_e661 + vec2<i32>(1i, 0i)) % _e664) + _e664) % _e664);
                            let _e685 = select((_e669 - _e682), _e682, (_e682 < _e663));
                            let _e689 = ((((_e661 + vec2<i32>(1i, 1i)) % _e664) + _e664) % _e664);
                            let _e692 = select((_e669 - _e689), _e689, (_e689 < _e663));
                            let _e697 = textureLoad(global_6, vec3<i32>(_e671.x, _e671.y, 0i).xy, 0i);
                            let _e702 = textureLoad(global_6, vec3<i32>(_e678.x, _e678.y, 0i).xy, 0i);
                            let _e707 = textureLoad(global_6, vec3<i32>(_e685.x, _e685.y, 0i).xy, 0i);
                            let _e712 = textureLoad(global_6, vec3<i32>(_e692.x, _e692.y, 0i).xy, 0i);
                            let _e714 = (_e642 - vec2<f32>(_e661));
                            let _e732 = mix((mix(_e697, _e707, vec4(_e714.x)) + ((_e702 - _e697) * _e714.y)), (mix(_e712, _e702, vec4((1f - _e714.x))) + ((_e707 - _e712) * (1f - _e714.y))), vec4(step(1f, (_e714.x + _e714.y))));
                            let _e733 = vec4((_e657 == 0u));
                            phi_6824_ = select(_e732, _e653, _e733);
                            phi_6826_ = select(_e655, _e732, _e733);
                            phi_6828_ = (_e657 + 1u);
                        }
                    }
                    if !(_e644) {
                        let _e904 = local_6;
                        phi_9480_ = _e904;
                    } else {
                        let _e741 = local_3;
                        let _e743 = local_4;
                        phi_9480_ = mix(_e741, _e743, vec4(fract(f32())));
                    }
                    let _e746 = phi_9480_;
                    phi_9495_ = _e746;
                    if ((_e620 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e746.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e763 = phi_9495_;
                    phi_9496_ = _e763;
                    break;
                }
            }
            let _e765 = phi_9496_;
            let _e769 = global_1.member[_e95].member;
            let _e773 = global_1.member[_e95].member_3;
            let _e778 = global_1.member[_e95].member_1[0i];
            let _e787 = fma(vec3((f32((((1664525u * (_e396 + ((((_e406 << u32(4u)) + 2738958700u) ^ (_e406 + 3816266640u)) ^ ((_e406 >> u32(5u)) + 3355524772u)))) + 1013904223u) & 16777215u)) * 0.000000059604645f)), vec3(_e778), _e584.xyz);
            let _e791 = fma((_e765.w - 1f), _e778, _e584.w);
            let _e793 = fma(2.0078433f, step(_e791, -0.50392157f), _e791);
            let _e795 = fma(-2.0078433f, step(1.5039216f, _e793), _e793);
            let _e798 = fma(2.0078433f, step(_e787.x, -1.0039216f), _e787.x);
            let _e803 = fma(2.0078433f, step(_e787.y, -1.0039216f), _e787.y);
            let _e808 = fma(2.0078433f, step(_e787.z, -1.0039216f), _e787.z);
            let _e813 = _e773.xyz;
            let _e816 = fma((_e769.xyz - _e813), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e798), _e798), fma(-2.0078433f, step(1.0039216f, _e803), _e803), fma(-2.0078433f, step(1.0039216f, _e808), _e808), _e795).xyz, _e813);
            let _e817 = fma(0f, 0f, _e795);
            let _e820 = fma(2.0078433f, step(_e816.x, -0.50392157f), _e816.x);
            let _e826 = fma(2.0078433f, step(_e816.y, -0.50392157f), _e816.y);
            let _e832 = fma(2.0078433f, step(_e816.z, -0.50392157f), _e816.z);
            let _e837 = fma(2.0078433f, step(_e817, -0.50392157f), _e817);
            let _e840 = clamp(fma(-2.0078433f, step(1.5039216f, _e837), _e837), 0f, 1f);
            let _e841 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e820), _e820), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e826), _e826), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e832), _e832), 0f, 1f), _e840);
            let _e846 = vec4<f32>(_e841.x, _e841.y, _e841.z, _e840);
            let _e850 = global_4.member[_e87].member_4;
            phi_11533_ = _e846;
            if (_e850 > 0u) {
                let _e871 = (f32(((_e850 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e846, vec4<f32>((f32(((_e850 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e850 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e850 >> u32(8u)) & 255u)) * 0.003921569f), _e871), vec4(_e871));
            }
            let _e876 = phi_11533_;
            phi_11534_ = _e876;
            phi_11535_ = true;
            break;
        }
    }
    let _e878 = phi_11534_;
    let _e880 = phi_11535_;
    if !(_e880) {
        discard;
    }
    global_13 = _e878;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_9 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    function_();
    let _e9 = global_13;
    return _e9;
}
