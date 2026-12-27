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

    let _e62 = global_6;
    let _e63 = global_7;
    let _e64 = global_8;
    let _e65 = global_9;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e63);
            let _e69 = dpdy(_e63);
            let _e73 = global_3.member[_e65].member;
            if (_e62.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e78 = global_3.member[_e65].member_2;
            let _e82 = global_1.member[_e78].member_7;
            let _e86 = global_1.member[_e78].member_8;
            let _e90 = global_1.member[_e78].member_9;
            let _e94 = global_1.member[_e78].member_10;
            let _e95 = global_3.member[_e65].member_2;
            let _e99 = global_2.member[_e95].member;
            let _e103 = global_2.member[_e95].member_1;
            let _e107 = global_2.member[_e95].member_4;
            let _e111 = global_2.member[_e95].member_6;
            switch i32(0u) {
                default: {
                    let _e117 = ((_e63 * 1f) * vec2<f32>(_e82, _e86));
                    phi_3800_ = _e117;
                    if !(((_e111 & 2u) != 0u)) {
                        phi_3800_ = (round((_e117 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e123 = phi_3800_;
                    phi_3806_ = _e123;
                    if ((_e111 & 32u) != 0u) {
                        phi_3806_ = (_e123 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e128 = phi_3806_;
                    let _e132 = fma(_e128, _e103, ((vec2<f32>(_e90, _e94) * _e99) * vec2<f32>(-0.25f, -0.25f)));
                    let _e134 = ((_e111 & 16u) != 0u);
                    if _e134 {
                        let _e135 = _e107.xy;
                        let _e137 = (_e135 / _e103);
                        let _e140 = textureSampleGrad(global_4, global_5, (_e132 / _e135), (_e68 / _e137), (_e69 / _e137));
                        phi_6595_ = _e140;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e143 = phi_3923_;
                        let _e145 = phi_3925_;
                        let _e147 = phi_3927_;
                        local = _e145;
                        local_1 = _e143;
                        local_2 = _e145;
                        if (_e147 < select(1u, 2u, _e134)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e151 = vec2<i32>(floor(_e132));
                            let _e153 = vec2<i32>(_e107.xy);
                            let _e154 = (vec2<i32>(2i, 1i) * _e153);
                            let _e157 = (((_e151 % _e154) + _e154) % _e154);
                            let _e159 = (_e154 - vec2<i32>(1i, 1i));
                            let _e165 = (_e153.y - 1i);
                            let _e167 = (_e151 + vec2<i32>(0i, 1i));
                            let _e170 = (((_e167 % _e154) + _e154) % _e154);
                            let _e177 = (_e151 + vec2<i32>(1i, 0i));
                            let _e180 = (((_e177 % _e154) + _e154) % _e154);
                            let _e187 = (_e151 + vec2<i32>(1i, 1i));
                            let _e190 = (((_e187 % _e154) + _e154) % _e154);
                            let _e199 = textureLoad(global_4, vec3<i32>(select((_e159 - _e157), _e157, (_e157 < _e153)).x, clamp(_e151.y, 0i, _e165), 0i).xy, 0i);
                            let _e202 = textureLoad(global_4, vec3<i32>(select((_e159 - _e170), _e170, (_e170 < _e153)).x, clamp(_e167.y, 0i, _e165), 0i).xy, 0i);
                            let _e205 = textureLoad(global_4, vec3<i32>(select((_e159 - _e180), _e180, (_e180 < _e153)).x, clamp(_e177.y, 0i, _e165), 0i).xy, 0i);
                            let _e208 = textureLoad(global_4, vec3<i32>(select((_e159 - _e190), _e190, (_e190 < _e153)).x, clamp(_e187.y, 0i, _e165), 0i).xy, 0i);
                            let _e210 = (_e132 - vec2<f32>(_e151));
                            let _e228 = mix((mix(_e199, _e205, vec4(_e210.x)) + ((_e202 - _e199) * _e210.y)), (mix(_e208, _e202, vec4((1f - _e210.x))) + ((_e205 - _e208) * (1f - _e210.y))), vec4(step(1f, (_e210.x + _e210.y))));
                            let _e229 = vec4((_e147 == 0u));
                            phi_3923_ = select(_e228, _e143, _e229);
                            phi_3925_ = select(_e145, _e228, _e229);
                            phi_3927_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e402 = local_2;
                        phi_6579_ = _e402;
                    } else {
                        let _e237 = local;
                        let _e239 = local_1;
                        phi_6579_ = mix(_e237, _e239, vec4(fract(f32())));
                    }
                    let _e242 = phi_6579_;
                    phi_6594_ = _e242;
                    if ((_e111 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e242.x, _e242.y, _e242.z, select(0f, 1f, ((i32((round((_e242.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e259 = phi_6594_;
                    phi_6595_ = _e259;
                    break;
                }
            }
            let _e261 = phi_6595_;
            let _e265 = global.member[_e73].member;
            let _e269 = global.member[_e73].member_3;
            let _e274 = global.member[_e73].member_1[0i];
            let _e277 = fma(_e261.xyz, _e64.xyz, vec3<f32>(0f, 0f, 0f));
            let _e280 = fma(_e261.w, _e269.w, 0f);
            let _e282 = fma(2.0078433f, step(_e280, -0.50392157f), _e280);
            let _e284 = fma(-2.0078433f, step(1.5039216f, _e282), _e282);
            let _e287 = fma(2.0078433f, step(_e277.x, -0.50392157f), _e277.x);
            let _e292 = fma(2.0078433f, step(_e277.y, -0.50392157f), _e277.y);
            let _e297 = fma(2.0078433f, step(_e277.z, -0.50392157f), _e277.z);
            let _e303 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e287), _e287), fma(-2.0078433f, step(1.5039216f, _e292), _e292), fma(-2.0078433f, step(1.5039216f, _e297), _e297), _e284).xyz, _e265.xyz, vec3<f32>(0f, 0f, 0f));
            let _e304 = fma(_e261.w, _e274, _e284);
            let _e307 = fma(2.0078433f, step(_e303.x, -0.50392157f), _e303.x);
            let _e313 = fma(2.0078433f, step(_e303.y, -0.50392157f), _e303.y);
            let _e319 = fma(2.0078433f, step(_e303.z, -0.50392157f), _e303.z);
            let _e324 = fma(2.0078433f, step(_e304, -0.50392157f), _e304);
            let _e329 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e324), _e324), 0f, 1f));
            if (_e329 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e334 = global.member[_e73].member_4;
            let _e345 = ((((_e334.xyz * _e64.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e307), _e307), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e313), _e313), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e319), _e319), 0f, 1f), _e324).xyz * (1f - _e64.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e349 = vec4<f32>(_e345.x, _e345.y, _e345.z, 1f);
            let _e355 = vec4<f32>(_e349.x, _e349.y, _e349.z, min(_e329, 0.02745098f));
            let _e359 = global_3.member[_e65].member_4;
            phi_11528_ = _e355;
            if (_e359 > 0u) {
                let _e380 = (f32(((_e359 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e355, vec4<f32>((f32(((_e359 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e359 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e359 >> u32(8u)) & 255u)) * 0.003921569f), _e380), vec4(_e380));
            }
            let _e385 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e385;
            phi_11531_ = true;
            break;
        }
    }
    let _e387 = phi_11529_;
    let _e389 = phi_11530_;
    let _e391 = phi_11531_;
    if !(_e391) {
        discard;
    }
    global_10 = _e389;
    global_11 = _e387;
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
