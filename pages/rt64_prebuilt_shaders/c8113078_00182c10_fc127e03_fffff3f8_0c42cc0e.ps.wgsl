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

    let _e61 = global_6;
    let _e62 = global_7;
    let _e63 = global_8;
    let _e64 = global_9;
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
                    let _e116 = ((_e62 * 1f) * vec2<f32>(_e81, _e85));
                    phi_3800_ = _e116;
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
                        let _e139 = textureSampleGrad(global_4, global_5, (_e131 / _e134), (_e67 / _e136), (_e68 / _e136));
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
                        local_2 = _e144;
                        if (_e146 < select(1u, 2u, _e133)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e150 = vec2<i32>(floor(_e131));
                            let _e152 = vec2<i32>(_e106.xy);
                            let _e153 = (vec2<i32>(1i, 2i) * _e152);
                            let _e156 = (((_e150 % _e153) + _e153) % _e153);
                            let _e158 = (_e153 - vec2<i32>(1i, 1i));
                            let _e163 = (_e152.x - 1i);
                            let _e166 = (_e150 + vec2<i32>(0i, 1i));
                            let _e169 = (((_e166 % _e153) + _e153) % _e153);
                            let _e176 = (_e150 + vec2<i32>(1i, 0i));
                            let _e179 = (((_e176 % _e153) + _e153) % _e153);
                            let _e186 = (_e150 + vec2<i32>(1i, 1i));
                            let _e189 = (((_e186 % _e153) + _e153) % _e153);
                            let _e198 = textureLoad(global_4, vec3<i32>(clamp(_e150.x, 0i, _e163), select((_e158 - _e156), _e156, (_e156 < _e152)).y, 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(clamp(_e166.x, 0i, _e163), select((_e158 - _e169), _e169, (_e169 < _e152)).y, 0i).xy, 0i);
                            let _e204 = textureLoad(global_4, vec3<i32>(clamp(_e176.x, 0i, _e163), select((_e158 - _e179), _e179, (_e179 < _e152)).y, 0i).xy, 0i);
                            let _e207 = textureLoad(global_4, vec3<i32>(clamp(_e186.x, 0i, _e163), select((_e158 - _e189), _e189, (_e189 < _e152)).y, 0i).xy, 0i);
                            let _e209 = (_e131 - vec2<f32>(_e150));
                            let _e227 = mix((mix(_e198, _e204, vec4(_e209.x)) + ((_e201 - _e198) * _e209.y)), (mix(_e207, _e201, vec4((1f - _e209.x))) + ((_e204 - _e207) * (1f - _e209.y))), vec4(step(1f, (_e209.x + _e209.y))));
                            let _e228 = vec4((_e146 == 0u));
                            phi_3923_ = select(_e227, _e142, _e228);
                            phi_3925_ = select(_e144, _e227, _e228);
                            phi_3927_ = (_e146 + 1u);
                        }
                    }
                    if !(_e133) {
                        let _e391 = local_2;
                        phi_6579_ = _e391;
                    } else {
                        let _e236 = local;
                        let _e238 = local_1;
                        phi_6579_ = mix(_e236, _e238, vec4(fract(f32())));
                    }
                    let _e241 = phi_6579_;
                    phi_6594_ = _e241;
                    if ((_e110 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e241.x, _e241.y, _e241.z, select(0f, 1f, ((i32((round((_e241.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e258 = phi_6594_;
                    phi_6595_ = _e258;
                    break;
                }
            }
            let _e260 = phi_6595_;
            let _e264 = global.member[_e72].member;
            let _e267 = fma(_e260.xyz, _e63.xyz, vec3<f32>(0f, 0f, 0f));
            let _e269 = fma(0f, 0f, _e260.w);
            let _e271 = fma(2.0078433f, step(_e269, -0.50392157f), _e269);
            let _e273 = fma(-2.0078433f, step(1.5039216f, _e271), _e271);
            let _e276 = fma(2.0078433f, step(_e267.x, -0.50392157f), _e267.x);
            let _e281 = fma(2.0078433f, step(_e267.y, -0.50392157f), _e267.y);
            let _e286 = fma(2.0078433f, step(_e267.z, -0.50392157f), _e267.z);
            let _e292 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e276), _e276), fma(-2.0078433f, step(1.5039216f, _e281), _e281), fma(-2.0078433f, step(1.5039216f, _e286), _e286), _e273).xyz, _e264.xyz, vec3<f32>(0f, 0f, 0f));
            let _e293 = fma(0f, 0f, _e273);
            let _e296 = fma(2.0078433f, step(_e292.x, -0.50392157f), _e292.x);
            let _e302 = fma(2.0078433f, step(_e292.y, -0.50392157f), _e292.y);
            let _e308 = fma(2.0078433f, step(_e292.z, -0.50392157f), _e292.z);
            let _e313 = fma(2.0078433f, step(_e293, -0.50392157f), _e293);
            let _e318 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e313), _e313), 0f, 1f));
            if (_e318 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e323 = global.member[_e72].member_4;
            let _e334 = ((((_e323.xyz * _e63.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e296), _e296), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e302), _e302), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e308), _e308), 0f, 1f), _e313).xyz * (1f - _e63.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e338 = vec4<f32>(_e334.x, _e334.y, _e334.z, 1f);
            let _e344 = vec4<f32>(_e338.x, _e338.y, _e338.z, min(_e318, 0.02745098f));
            let _e348 = global_3.member[_e64].member_4;
            phi_11528_ = _e344;
            if (_e348 > 0u) {
                let _e369 = (f32(((_e348 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e344, vec4<f32>((f32(((_e348 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e348 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e348 >> u32(8u)) & 255u)) * 0.003921569f), _e369), vec4(_e369));
            }
            let _e374 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e374;
            phi_11531_ = true;
            break;
        }
    }
    let _e376 = phi_11529_;
    let _e378 = phi_11530_;
    let _e380 = phi_11531_;
    if !(_e380) {
        discard;
    }
    global_10 = _e378;
    global_11 = _e376;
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
