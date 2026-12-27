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
@group(1) @binding(8)
var global_5: sampler;
var<private> global_6: vec4<f32>;
var<private> global_7: vec2<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: u32;
var<private> global_10: vec4<f32>;
var<private> global_11: vec4<f32>;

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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e63 = global_6;
    let _e64 = global_7;
    let _e65 = global_8;
    let _e66 = global_9;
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
                    let _e118 = ((_e64 * 1f) * vec2<f32>(_e83, _e87));
                    phi_3800_ = _e118;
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
                        let _e141 = textureSampleGrad(global_4, global_5, (_e133 / _e136), (_e69 / _e138), (_e70 / _e138));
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
                        local_2 = _e146;
                        if (_e148 < select(1u, 2u, _e135)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e152 = vec2<i32>(floor(_e133));
                            let _e154 = vec2<i32>(_e108.xy);
                            let _e155 = (vec2<i32>(1i, 1i) * _e154);
                            let _e158 = (((_e152 % _e155) + _e155) % _e155);
                            let _e160 = (_e155 - vec2<i32>(1i, 1i));
                            let _e166 = (_e154.y - 1i);
                            let _e168 = (_e152 + vec2<i32>(0i, 1i));
                            let _e171 = (((_e168 % _e155) + _e155) % _e155);
                            let _e178 = (_e152 + vec2<i32>(1i, 0i));
                            let _e181 = (((_e178 % _e155) + _e155) % _e155);
                            let _e188 = (_e152 + vec2<i32>(1i, 1i));
                            let _e191 = (((_e188 % _e155) + _e155) % _e155);
                            let _e200 = textureLoad(global_4, vec3<i32>(select((_e160 - _e158), _e158, (_e158 < _e154)).x, clamp(_e152.y, 0i, _e166), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(select((_e160 - _e171), _e171, (_e171 < _e154)).x, clamp(_e168.y, 0i, _e166), 0i).xy, 0i);
                            let _e206 = textureLoad(global_4, vec3<i32>(select((_e160 - _e181), _e181, (_e181 < _e154)).x, clamp(_e178.y, 0i, _e166), 0i).xy, 0i);
                            let _e209 = textureLoad(global_4, vec3<i32>(select((_e160 - _e191), _e191, (_e191 < _e154)).x, clamp(_e188.y, 0i, _e166), 0i).xy, 0i);
                            let _e211 = (_e133 - vec2<f32>(_e152));
                            let _e229 = mix((mix(_e200, _e206, vec4(_e211.x)) + ((_e203 - _e200) * _e211.y)), (mix(_e209, _e203, vec4((1f - _e211.x))) + ((_e206 - _e209) * (1f - _e211.y))), vec4(step(1f, (_e211.x + _e211.y))));
                            let _e230 = vec4((_e148 == 0u));
                            phi_3923_ = select(_e229, _e144, _e230);
                            phi_3925_ = select(_e146, _e229, _e230);
                            phi_3927_ = (_e148 + 1u);
                        }
                    }
                    if !(_e135) {
                        let _e398 = local_2;
                        phi_6579_ = _e398;
                    } else {
                        let _e238 = local;
                        let _e240 = local_1;
                        phi_6579_ = mix(_e238, _e240, vec4(fract(f32())));
                    }
                    let _e243 = phi_6579_;
                    phi_6594_ = _e243;
                    if ((_e112 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e243.x, _e243.y, _e243.z, select(0f, 1f, ((i32((round((_e243.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e260 = phi_6594_;
                    phi_6595_ = _e260;
                    break;
                }
            }
            let _e262 = phi_6595_;
            let _e266 = global.member[_e74].member;
            let _e270 = global.member[_e74].member_3;
            let _e273 = fma(_e262.xyz, _e65.xyz, vec3<f32>(0f, 0f, 0f));
            let _e275 = fma(0f, 0f, _e262.w);
            let _e277 = fma(2.0078433f, step(_e275, -0.50392157f), _e275);
            let _e279 = fma(-2.0078433f, step(1.5039216f, _e277), _e277);
            let _e282 = fma(2.0078433f, step(_e273.x, -1.0039216f), _e273.x);
            let _e287 = fma(2.0078433f, step(_e273.y, -1.0039216f), _e273.y);
            let _e292 = fma(2.0078433f, step(_e273.z, -1.0039216f), _e273.z);
            let _e298 = fma(_e266.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e282), _e282), fma(-2.0078433f, step(1.0039216f, _e287), _e287), fma(-2.0078433f, step(1.0039216f, _e292), _e292), _e279).xyz, vec3<f32>(0f, 0f, 0f));
            let _e300 = fma(_e279, _e270.w, 0f);
            let _e303 = fma(2.0078433f, step(_e298.x, -0.50392157f), _e298.x);
            let _e309 = fma(2.0078433f, step(_e298.y, -0.50392157f), _e298.y);
            let _e315 = fma(2.0078433f, step(_e298.z, -0.50392157f), _e298.z);
            let _e320 = fma(2.0078433f, step(_e300, -0.50392157f), _e300);
            let _e325 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e320), _e320), 0f, 1f));
            if (_e325 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e330 = global.member[_e74].member_4;
            let _e341 = ((((_e330.xyz * _e65.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e303), _e303), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e309), _e309), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e315), _e315), 0f, 1f), _e320).xyz * (1f - _e65.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e345 = vec4<f32>(_e341.x, _e341.y, _e341.z, 1f);
            let _e351 = vec4<f32>(_e345.x, _e345.y, _e345.z, min(_e325, 0.02745098f));
            let _e355 = global_3.member[_e66].member_4;
            phi_11528_ = _e351;
            if (_e355 > 0u) {
                let _e376 = (f32(((_e355 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e351, vec4<f32>((f32(((_e355 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e355 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e355 >> u32(8u)) & 255u)) * 0.003921569f), _e376), vec4(_e376));
            }
            let _e381 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e381;
            phi_11531_ = true;
            break;
        }
    }
    let _e383 = phi_11529_;
    let _e385 = phi_11530_;
    let _e387 = phi_11531_;
    if !(_e387) {
        discard;
    }
    global_10 = _e385;
    global_11 = _e383;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e10 = global_10;
    let _e11 = global_11;
    return FragmentOutput(_e10, _e11);
}
