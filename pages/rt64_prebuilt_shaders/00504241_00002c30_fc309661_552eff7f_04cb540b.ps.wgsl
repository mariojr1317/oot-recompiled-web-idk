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
@group(1) @binding(8)
var global_5: sampler;
@group(3) @binding(0)
var<uniform> global_6: type_30;
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;
var<private> global_12: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e63 = global_7;
    let _e64 = global_8;
    let _e65 = global_10;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e64);
            let _e69 = dpdy(_e64);
            let _e73 = global_3.member[_e65].member;
            if (_e63.z > 1f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e78 = global_6.member_1;
            let _e79 = _e78.yy;
            let _e81 = global_6.member_2;
            let _e82 = vec2<f32>(_e81, 0f);
            let _e83 = (floor(_e63.xy) + _e82);
            let _e87 = fma(-(floor((_e83 / _e79))), _e79, _e83);
            let _e92 = (select(_e87, (_e87 - _e79), (_e87 > (_e79 - vec2<f32>(0.015625f, 0.015625f)))) - _e82);
            let _e101 = vec2<f32>(_e68.x, _e69.y);
            let _e110 = global_3.member[_e65].member_5;
            let _e114 = global_3.member[_e65].member_6;
            let _e118 = global_3.member[_e65].member_7;
            let _e122 = global_3.member[_e65].member_8;
            let _e123 = vec2<f32>(_e118, _e122);
            phi_672_ = fma(-((vec2<f32>((_e92.x + _e81), _e92.y) % _e79)), _e101, _e64);
            if any((_e123 != vec2<f32>(0f, 0f))) {
                let _e126 = vec2<f32>(_e110, _e114);
                phi_672_ = fma(floor((((_e64 + ((_e68 + _e69) * 0.5f)) - _e126) / (_e123 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e123 == vec2<f32>(0f, 0f)))))), _e123, _e126);
            }
            let _e138 = phi_672_;
            let _e142 = global_3.member[_e65].member_2;
            let _e146 = global_1.member[_e142].member_7;
            let _e150 = global_1.member[_e142].member_8;
            let _e154 = global_1.member[_e142].member_9;
            let _e158 = global_1.member[_e142].member_10;
            let _e159 = global_3.member[_e65].member_2;
            let _e163 = global_2.member[_e159].member;
            let _e167 = global_2.member[_e159].member_1;
            let _e171 = global_2.member[_e159].member_4;
            let _e175 = global_2.member[_e159].member_6;
            let _e177 = ((_e175 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e183 = ((select(_e138, fma(-(min(_e101, vec2<f32>(0f, 0f))), _e79, _e64), vec2(_e177)) * 1f) * vec2<f32>(_e146, _e150));
                    phi_3800_ = _e183;
                    if !(_e177) {
                        phi_3800_ = (round((_e183 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e189 = phi_3800_;
                    phi_3806_ = _e189;
                    if ((_e175 & 32u) != 0u) {
                        phi_3806_ = (_e189 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e194 = phi_3806_;
                    let _e198 = fma(_e194, _e167, ((vec2<f32>(_e154, _e158) * _e163) * vec2<f32>(-0.25f, -0.25f)));
                    let _e200 = ((_e175 & 16u) != 0u);
                    if _e200 {
                        let _e201 = _e171.xy;
                        let _e203 = (_e201 / _e167);
                        let _e206 = textureSampleGrad(global_4, global_5, (_e198 / _e201), (_e68 / _e203), (_e69 / _e203));
                        phi_6595_ = _e206;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e209 = phi_3923_;
                        let _e211 = phi_3925_;
                        let _e213 = phi_3927_;
                        local = _e211;
                        local_1 = _e209;
                        local_2 = _e211;
                        if (_e213 < select(1u, 2u, _e200)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e217 = vec2<i32>(floor(_e198));
                            let _e219 = vec2<i32>(_e171.xy);
                            let _e222 = (_e219.x - 1i);
                            let _e226 = (_e219.y - 1i);
                            let _e228 = (_e217 + vec2<i32>(0i, 1i));
                            let _e233 = (_e217 + vec2<i32>(1i, 0i));
                            let _e238 = (_e217 + vec2<i32>(1i, 1i));
                            let _e245 = textureLoad(global_4, vec3<i32>(clamp(_e217.x, 0i, _e222), clamp(_e217.y, 0i, _e226), 0i).xy, 0i);
                            let _e248 = textureLoad(global_4, vec3<i32>(clamp(_e228.x, 0i, _e222), clamp(_e228.y, 0i, _e226), 0i).xy, 0i);
                            let _e251 = textureLoad(global_4, vec3<i32>(clamp(_e233.x, 0i, _e222), clamp(_e233.y, 0i, _e226), 0i).xy, 0i);
                            let _e254 = textureLoad(global_4, vec3<i32>(clamp(_e238.x, 0i, _e222), clamp(_e238.y, 0i, _e226), 0i).xy, 0i);
                            let _e256 = (_e198 - vec2<f32>(_e217));
                            let _e274 = mix((mix(_e245, _e251, vec4(_e256.x)) + ((_e248 - _e245) * _e256.y)), (mix(_e254, _e248, vec4((1f - _e256.x))) + ((_e251 - _e254) * (1f - _e256.y))), vec4(step(1f, (_e256.x + _e256.y))));
                            let _e275 = vec4((_e213 == 0u));
                            phi_3923_ = select(_e274, _e209, _e275);
                            phi_3925_ = select(_e211, _e274, _e275);
                            phi_3927_ = (_e213 + 1u);
                        }
                    }
                    if !(_e200) {
                        let _e411 = local_2;
                        phi_6579_ = _e411;
                    } else {
                        let _e283 = local;
                        let _e285 = local_1;
                        phi_6579_ = mix(_e283, _e285, vec4(fract(f32())));
                    }
                    let _e288 = phi_6579_;
                    phi_6594_ = _e288;
                    if ((_e175 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e288.x, _e288.y, _e288.z, select(0f, 1f, ((i32((round((_e288.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e305 = phi_6594_;
                    phi_6595_ = _e305;
                    break;
                }
            }
            let _e307 = phi_6595_;
            let _e311 = global.member[_e73].member;
            let _e315 = global.member[_e73].member_3;
            let _e317 = _e315.xyz;
            let _e320 = fma((_e311.xyz - _e317), _e307.xyz, _e317);
            let _e323 = fma(_e307.w, _e311.w, 0f);
            let _e326 = fma(2.0078433f, step(_e320.x, -0.50392157f), _e320.x);
            let _e332 = fma(2.0078433f, step(_e320.y, -0.50392157f), _e320.y);
            let _e338 = fma(2.0078433f, step(_e320.z, -0.50392157f), _e320.z);
            let _e343 = fma(2.0078433f, step(_e323, -0.50392157f), _e323);
            let _e346 = clamp(fma(-2.0078433f, step(1.5039216f, _e343), _e343), 0f, 1f);
            let _e351 = global.member[_e73].member_5[3i];
            if (_e346 < _e351) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e353 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e326), _e326), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e332), _e332), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e338), _e338), 0f, 1f), _e346);
            let _e363 = vec4<f32>(_e353.x, _e353.y, _e353.z, 0.02745098f);
            let _e367 = global_3.member[_e65].member_4;
            phi_11528_ = _e363;
            if (_e367 > 0u) {
                let _e388 = (f32(((_e367 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e363, vec4<f32>((f32(((_e367 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e367 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e367 >> u32(8u)) & 255u)) * 0.003921569f), _e388), vec4(_e388));
            }
            let _e393 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e346);
            phi_11530_ = _e393;
            phi_11531_ = true;
            break;
        }
    }
    let _e395 = phi_11529_;
    let _e397 = phi_11530_;
    let _e399 = phi_11531_;
    if !(_e399) {
        discard;
    }
    global_11 = _e397;
    global_12 = _e395;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e10 = global_11;
    let _e11 = global_12;
    return FragmentOutput(_e10, _e11);
}
