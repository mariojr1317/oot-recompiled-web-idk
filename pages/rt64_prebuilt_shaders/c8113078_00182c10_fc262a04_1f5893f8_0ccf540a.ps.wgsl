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

    let _e63 = global_8;
    let _e64 = global_9;
    let _e65 = global_10;
    let _e66 = global_11;
    switch i32(0u) {
        default: {
            let _e69 = dpdx(_e64);
            let _e70 = dpdy(_e64);
            let _e74 = global_3.member[_e66].member;
            if (_e63.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e79 = global_3.member[_e66].member_2;
            let _e83 = global_1.member[_e79].member_7;
            let _e87 = global_1.member[_e79].member_8;
            let _e91 = global_1.member[_e79].member_9;
            let _e95 = global_1.member[_e79].member_10;
            let _e96 = global_3.member[_e66].member_2;
            let _e100 = global_2.member[_e96].member;
            let _e104 = global_2.member[_e96].member_1;
            let _e108 = global_2.member[_e96].member_4;
            let _e112 = global_2.member[_e96].member_6;
            switch i32(0u) {
                default: {
                    let _e116 = (_e64 * 1f);
                    let _e118 = (_e116 * vec2<f32>(_e83, _e87));
                    phi_3800_ = _e118;
                    local_2 = _e116;
                    if !(((_e112 & 2u) != 0u)) {
                        phi_3800_ = (round((_e118 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e124 = phi_3800_;
                    phi_3806_ = _e124;
                    if ((_e112 & 32u) != 0u) {
                        phi_3806_ = (_e124 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e129 = phi_3806_;
                    let _e133 = fma(_e129, _e104, ((vec2<f32>(_e91, _e95) * _e100) * vec2<f32>(-0.25f, -0.25f)));
                    let _e135 = ((_e112 & 16u) != 0u);
                    if _e135 {
                        let _e136 = _e108.xy;
                        let _e138 = (_e136 / _e104);
                        let _e141 = textureSampleGrad(global_4, global_6, (_e133 / _e136), (_e69 / _e138), (_e70 / _e138));
                        phi_6595_ = _e141;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e144 = phi_3923_;
                        let _e146 = phi_3925_;
                        let _e148 = phi_3927_;
                        local = _e146;
                        local_1 = _e144;
                        local_5 = _e146;
                        if (_e148 < select(1u, 2u, _e135)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e152 = vec2<i32>(floor(_e133));
                            let _e154 = vec2<i32>(_e108.xy);
                            let _e157 = (_e154.x - 1i);
                            let _e161 = (_e154.y - 1i);
                            let _e163 = (_e152 + vec2<i32>(0i, 1i));
                            let _e168 = (_e152 + vec2<i32>(1i, 0i));
                            let _e173 = (_e152 + vec2<i32>(1i, 1i));
                            let _e180 = textureLoad(global_4, vec3<i32>(clamp(_e152.x, 0i, _e157), clamp(_e152.y, 0i, _e161), 0i).xy, 0i);
                            let _e183 = textureLoad(global_4, vec3<i32>(clamp(_e163.x, 0i, _e157), clamp(_e163.y, 0i, _e161), 0i).xy, 0i);
                            let _e186 = textureLoad(global_4, vec3<i32>(clamp(_e168.x, 0i, _e157), clamp(_e168.y, 0i, _e161), 0i).xy, 0i);
                            let _e189 = textureLoad(global_4, vec3<i32>(clamp(_e173.x, 0i, _e157), clamp(_e173.y, 0i, _e161), 0i).xy, 0i);
                            let _e191 = (_e133 - vec2<f32>(_e152));
                            let _e209 = mix((mix(_e180, _e186, vec4(_e191.x)) + ((_e183 - _e180) * _e191.y)), (mix(_e189, _e183, vec4((1f - _e191.x))) + ((_e186 - _e189) * (1f - _e191.y))), vec4(step(1f, (_e191.x + _e191.y))));
                            let _e210 = vec4((_e148 == 0u));
                            phi_3923_ = select(_e209, _e144, _e210);
                            phi_3925_ = select(_e146, _e209, _e210);
                            phi_3927_ = (_e148 + 1u);
                        }
                    }
                    if !(_e135) {
                        let _e550 = local_5;
                        phi_6579_ = _e550;
                    } else {
                        let _e218 = local;
                        let _e220 = local_1;
                        phi_6579_ = mix(_e218, _e220, vec4(fract(f32())));
                    }
                    let _e223 = phi_6579_;
                    phi_6594_ = _e223;
                    if ((_e112 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e223.x, _e223.y, _e223.z, select(0f, 1f, ((i32((round((_e223.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e240 = phi_6594_;
                    phi_6595_ = _e240;
                    break;
                }
            }
            let _e242 = phi_6595_;
            let _e243 = global_3.member[_e66].member_2;
            let _e244 = (_e243 + 1u);
            let _e248 = global_1.member[_e244].member_7;
            let _e252 = global_1.member[_e244].member_8;
            let _e256 = global_1.member[_e244].member_9;
            let _e260 = global_1.member[_e244].member_10;
            let _e261 = global_3.member[_e66].member_2;
            let _e262 = (_e261 + 1u);
            let _e266 = global_2.member[_e262].member;
            let _e270 = global_2.member[_e262].member_1;
            let _e274 = global_2.member[_e262].member_4;
            let _e278 = global_2.member[_e262].member_6;
            switch i32(0u) {
                default: {
                    let _e284 = local_2;
                    let _e285 = (_e284 * vec2<f32>(_e248, _e252));
                    phi_6695_ = _e285;
                    if !(((_e278 & 2u) != 0u)) {
                        phi_6695_ = (round((_e285 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e291 = phi_6695_;
                    phi_6708_ = _e291;
                    if ((_e278 & 32u) != 0u) {
                        phi_6708_ = (_e291 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e296 = phi_6708_;
                    let _e300 = fma(_e296, _e270, ((vec2<f32>(_e256, _e260) * _e266) * vec2<f32>(-0.25f, -0.25f)));
                    let _e302 = ((_e278 & 16u) != 0u);
                    if _e302 {
                        let _e303 = _e274.xy;
                        let _e305 = (_e303 / _e270);
                        let _e308 = textureSampleGrad(global_5, global_7, (_e300 / _e303), (_e69 / _e305), (_e70 / _e305));
                        phi_9496_ = _e308;
                        break;
                    }
                    phi_6824_ = vec4<f32>();
                    phi_6826_ = vec4<f32>();
                    phi_6828_ = 0u;
                    loop {
                        let _e311 = phi_6824_;
                        let _e313 = phi_6826_;
                        let _e315 = phi_6828_;
                        local_3 = _e313;
                        local_4 = _e311;
                        local_6 = _e313;
                        if (_e315 < select(1u, 2u, _e302)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e319 = vec2<i32>(floor(_e300));
                            let _e321 = vec2<i32>(_e274.xy);
                            let _e324 = (_e321.x - 1i);
                            let _e328 = (_e321.y - 1i);
                            let _e330 = (_e319 + vec2<i32>(0i, 1i));
                            let _e335 = (_e319 + vec2<i32>(1i, 0i));
                            let _e340 = (_e319 + vec2<i32>(1i, 1i));
                            let _e347 = textureLoad(global_5, vec3<i32>(clamp(_e319.x, 0i, _e324), clamp(_e319.y, 0i, _e328), 0i).xy, 0i);
                            let _e350 = textureLoad(global_5, vec3<i32>(clamp(_e330.x, 0i, _e324), clamp(_e330.y, 0i, _e328), 0i).xy, 0i);
                            let _e353 = textureLoad(global_5, vec3<i32>(clamp(_e335.x, 0i, _e324), clamp(_e335.y, 0i, _e328), 0i).xy, 0i);
                            let _e356 = textureLoad(global_5, vec3<i32>(clamp(_e340.x, 0i, _e324), clamp(_e340.y, 0i, _e328), 0i).xy, 0i);
                            let _e358 = (_e300 - vec2<f32>(_e319));
                            let _e376 = mix((mix(_e347, _e353, vec4(_e358.x)) + ((_e350 - _e347) * _e358.y)), (mix(_e356, _e350, vec4((1f - _e358.x))) + ((_e353 - _e356) * (1f - _e358.y))), vec4(step(1f, (_e358.x + _e358.y))));
                            let _e377 = vec4((_e315 == 0u));
                            phi_6824_ = select(_e376, _e311, _e377);
                            phi_6826_ = select(_e313, _e376, _e377);
                            phi_6828_ = (_e315 + 1u);
                        }
                    }
                    if !(_e302) {
                        let _e563 = local_6;
                        phi_9480_ = _e563;
                    } else {
                        let _e385 = local_3;
                        let _e387 = local_4;
                        phi_9480_ = mix(_e385, _e387, vec4(fract(f32())));
                    }
                    let _e390 = phi_9480_;
                    phi_9495_ = _e390;
                    if ((_e278 & 1u) != 0u) {
                        phi_9495_ = vec4<f32>(_e390.x, _e390.y, _e390.z, select(0f, 1f, ((i32((round((_e390.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e407 = phi_9495_;
                    phi_9496_ = _e407;
                    break;
                }
            }
            let _e409 = phi_9496_;
            let _e413 = global.member[_e74].member_3;
            let _e418 = global.member[_e74].member_1[0i];
            let _e420 = _e242.xyz;
            let _e424 = fma((_e409.xyz - _e420), vec3(_e413.w), _e420);
            let _e428 = fma((_e409.w - _e242.w), _e413.w, _e242.w);
            let _e430 = fma(2.0078433f, step(_e428, -0.50392157f), _e428);
            let _e432 = fma(-2.0078433f, step(1.5039216f, _e430), _e430);
            let _e435 = fma(2.0078433f, step(_e424.x, -0.50392157f), _e424.x);
            let _e440 = fma(2.0078433f, step(_e424.y, -0.50392157f), _e424.y);
            let _e445 = fma(2.0078433f, step(_e424.z, -0.50392157f), _e424.z);
            let _e451 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e435), _e435), fma(-2.0078433f, step(1.5039216f, _e440), _e440), fma(-2.0078433f, step(1.5039216f, _e445), _e445), _e432).xyz, _e65.xyz, vec3<f32>(0f, 0f, 0f));
            let _e452 = fma(_e242.w, _e418, _e432);
            let _e455 = fma(2.0078433f, step(_e451.x, -0.50392157f), _e451.x);
            let _e461 = fma(2.0078433f, step(_e451.y, -0.50392157f), _e451.y);
            let _e467 = fma(2.0078433f, step(_e451.z, -0.50392157f), _e451.z);
            let _e472 = fma(2.0078433f, step(_e452, -0.50392157f), _e452);
            let _e477 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e472), _e472), 0f, 1f));
            if (_e477 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e482 = global.member[_e74].member_4;
            let _e493 = ((((_e482.xyz * _e65.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e455), _e455), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e461), _e461), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e467), _e467), 0f, 1f), _e472).xyz * (1f - _e65.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e497 = vec4<f32>(_e493.x, _e493.y, _e493.z, 1f);
            let _e503 = vec4<f32>(_e497.x, _e497.y, _e497.z, min(_e477, 0.02745098f));
            let _e507 = global_3.member[_e66].member_4;
            phi_11528_ = _e503;
            if (_e507 > 0u) {
                let _e528 = (f32(((_e507 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e503, vec4<f32>((f32(((_e507 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e507 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e507 >> u32(8u)) & 255u)) * 0.003921569f), _e528), vec4(_e528));
            }
            let _e533 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e533;
            phi_11531_ = true;
            break;
        }
    }
    let _e535 = phi_11529_;
    let _e537 = phi_11530_;
    let _e539 = phi_11531_;
    if !(_e539) {
        discard;
    }
    global_12 = _e537;
    global_13 = _e535;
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
