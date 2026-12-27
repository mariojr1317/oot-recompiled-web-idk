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
                            let _e155 = (vec2<i32>(2i, 1i) * _e154);
                            let _e158 = (((_e152 % _e155) + _e155) % _e155);
                            let _e160 = (_e155 - vec2<i32>(1i, 1i));
                            let _e162 = select((_e160 - _e158), _e158, (_e158 < _e154));
                            let _e166 = ((((_e152 + vec2<i32>(0i, 1i)) % _e155) + _e155) % _e155);
                            let _e169 = select((_e160 - _e166), _e166, (_e166 < _e154));
                            let _e173 = ((((_e152 + vec2<i32>(1i, 0i)) % _e155) + _e155) % _e155);
                            let _e176 = select((_e160 - _e173), _e173, (_e173 < _e154));
                            let _e180 = ((((_e152 + vec2<i32>(1i, 1i)) % _e155) + _e155) % _e155);
                            let _e183 = select((_e160 - _e180), _e180, (_e180 < _e154));
                            let _e188 = textureLoad(global_4, vec3<i32>(_e162.x, _e162.y, 0i).xy, 0i);
                            let _e193 = textureLoad(global_4, vec3<i32>(_e169.x, _e169.y, 0i).xy, 0i);
                            let _e198 = textureLoad(global_4, vec3<i32>(_e176.x, _e176.y, 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(_e183.x, _e183.y, 0i).xy, 0i);
                            let _e205 = (_e133 - vec2<f32>(_e152));
                            let _e223 = mix((mix(_e188, _e198, vec4(_e205.x)) + ((_e193 - _e188) * _e205.y)), (mix(_e203, _e193, vec4((1f - _e205.x))) + ((_e198 - _e203) * (1f - _e205.y))), vec4(step(1f, (_e205.x + _e205.y))));
                            let _e224 = vec4((_e148 == 0u));
                            phi_3923_ = select(_e223, _e144, _e224);
                            phi_3925_ = select(_e146, _e223, _e224);
                            phi_3927_ = (_e148 + 1u);
                        }
                    }
                    if !(_e135) {
                        let _e514 = local_5;
                        phi_6579_ = _e514;
                    } else {
                        let _e232 = local;
                        let _e234 = local_1;
                        phi_6579_ = mix(_e232, _e234, vec4(fract(f32())));
                    }
                    let _e237 = phi_6579_;
                    phi_6595_ = _e237;
                    break;
                }
            }
            let _e239 = phi_6595_;
            let _e240 = global_3.member[_e66].member_2;
            let _e241 = (_e240 + 1u);
            let _e245 = global_1.member[_e241].member_7;
            let _e249 = global_1.member[_e241].member_8;
            let _e253 = global_1.member[_e241].member_9;
            let _e257 = global_1.member[_e241].member_10;
            let _e258 = global_3.member[_e66].member_2;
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
                        let _e305 = textureSampleGrad(global_5, global_7, (_e297 / _e300), (_e69 / _e302), (_e70 / _e302));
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
                            let _e321 = (_e318.x - 1i);
                            let _e325 = (_e318.y - 1i);
                            let _e327 = (_e316 + vec2<i32>(0i, 1i));
                            let _e332 = (_e316 + vec2<i32>(1i, 0i));
                            let _e337 = (_e316 + vec2<i32>(1i, 1i));
                            let _e344 = textureLoad(global_5, vec3<i32>(clamp(_e316.x, 0i, _e321), clamp(_e316.y, 0i, _e325), 0i).xy, 0i);
                            let _e347 = textureLoad(global_5, vec3<i32>(clamp(_e327.x, 0i, _e321), clamp(_e327.y, 0i, _e325), 0i).xy, 0i);
                            let _e350 = textureLoad(global_5, vec3<i32>(clamp(_e332.x, 0i, _e321), clamp(_e332.y, 0i, _e325), 0i).xy, 0i);
                            let _e353 = textureLoad(global_5, vec3<i32>(clamp(_e337.x, 0i, _e321), clamp(_e337.y, 0i, _e325), 0i).xy, 0i);
                            let _e355 = (_e297 - vec2<f32>(_e316));
                            let _e373 = mix((mix(_e344, _e350, vec4(_e355.x)) + ((_e347 - _e344) * _e355.y)), (mix(_e353, _e347, vec4((1f - _e355.x))) + ((_e350 - _e353) * (1f - _e355.y))), vec4(step(1f, (_e355.x + _e355.y))));
                            let _e374 = vec4((_e312 == 0u));
                            phi_6824_ = select(_e373, _e308, _e374);
                            phi_6826_ = select(_e310, _e373, _e374);
                            phi_6828_ = (_e312 + 1u);
                        }
                    }
                    if !(_e299) {
                        let _e526 = local_6;
                        phi_9480_ = _e526;
                    } else {
                        let _e382 = local_3;
                        let _e384 = local_4;
                        phi_9480_ = mix(_e382, _e384, vec4(fract(f32())));
                    }
                    let _e387 = phi_9480_;
                    phi_9496_ = _e387;
                    break;
                }
            }
            let _e389 = phi_9496_;
            let _e393 = global.member[_e74].member_3;
            let _e395 = _e239.xyz;
            let _e399 = fma((_e389.xyz - _e395), vec3(_e393.w), _e395);
            let _e400 = fma(0f, 0f, 1f);
            let _e402 = fma(2.0078433f, step(_e400, -0.50392157f), _e400);
            let _e407 = fma(2.0078433f, step(_e399.x, -0.50392157f), _e399.x);
            let _e412 = fma(2.0078433f, step(_e399.y, -0.50392157f), _e399.y);
            let _e417 = fma(2.0078433f, step(_e399.z, -0.50392157f), _e399.z);
            let _e423 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e407), _e407), fma(-2.0078433f, step(1.5039216f, _e412), _e412), fma(-2.0078433f, step(1.5039216f, _e417), _e417), fma(-2.0078433f, step(1.5039216f, _e402), _e402)).xyz, _e65.xyz, vec3<f32>(0f, 0f, 0f));
            let _e426 = fma(2.0078433f, step(_e423.x, -0.50392157f), _e423.x);
            let _e432 = fma(2.0078433f, step(_e423.y, -0.50392157f), _e423.y);
            let _e438 = fma(2.0078433f, step(_e423.z, -0.50392157f), _e423.z);
            let _e446 = global.member[_e74].member_4;
            let _e457 = ((((_e446.xyz * _e65.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e426), _e426), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e432), _e432), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e438), _e438), 0f, 1f), f32()).xyz * (1f - _e65.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e461 = vec4<f32>(_e457.x, _e457.y, _e457.z, 1f);
            let _e467 = vec4<f32>(_e461.x, _e461.y, _e461.z, min(0.03137255f, 0.02745098f));
            let _e471 = global_3.member[_e66].member_4;
            phi_11528_ = _e467;
            if (_e471 > 0u) {
                let _e492 = (f32(((_e471 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e467, vec4<f32>((f32(((_e471 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e471 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e471 >> u32(8u)) & 255u)) * 0.003921569f), _e492), vec4(_e492));
            }
            let _e497 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e497;
            phi_11531_ = true;
            break;
        }
    }
    let _e499 = phi_11529_;
    let _e501 = phi_11530_;
    let _e503 = phi_11531_;
    if !(_e503) {
        discard;
    }
    global_12 = _e501;
    global_13 = _e499;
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
