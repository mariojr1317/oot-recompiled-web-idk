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
                            let _e154 = (vec2<i32>(1i, 1i) * _e153);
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
                        let _e361 = local_2;
                        phi_6579_ = _e361;
                    } else {
                        let _e237 = local;
                        let _e239 = local_1;
                        phi_6579_ = mix(_e237, _e239, vec4(fract(f32())));
                    }
                    let _e242 = phi_6579_;
                    phi_6595_ = _e242;
                    break;
                }
            }
            let _e244 = phi_6595_;
            let _e248 = global.member[_e73].member;
            let _e251 = fma(_e244.xyz, _e64.xyz, vec3<f32>(0f, 0f, 0f));
            let _e254 = fma(2.0078433f, step(_e251.x, -1.0039216f), _e251.x);
            let _e259 = fma(2.0078433f, step(_e251.y, -1.0039216f), _e251.y);
            let _e264 = fma(2.0078433f, step(_e251.z, -1.0039216f), _e251.z);
            let _e270 = fma(_e248.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e254), _e254), fma(-2.0078433f, step(1.0039216f, _e259), _e259), fma(-2.0078433f, step(1.0039216f, _e264), _e264), f32()).xyz, vec3<f32>(0f, 0f, 0f));
            let _e273 = fma(2.0078433f, step(_e270.x, -0.50392157f), _e270.x);
            let _e279 = fma(2.0078433f, step(_e270.y, -0.50392157f), _e270.y);
            let _e285 = fma(2.0078433f, step(_e270.z, -0.50392157f), _e270.z);
            let _e293 = global.member[_e73].member_4;
            let _e304 = ((((_e293.xyz * _e64.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e273), _e273), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e279), _e279), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e285), _e285), 0f, 1f), f32()).xyz * (1f - _e64.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e308 = vec4<f32>(_e304.x, _e304.y, _e304.z, 1f);
            let _e314 = vec4<f32>(_e308.x, _e308.y, _e308.z, min(0.03137255f, 0.02745098f));
            let _e318 = global_3.member[_e65].member_4;
            phi_11528_ = _e314;
            if (_e318 > 0u) {
                let _e339 = (f32(((_e318 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e314, vec4<f32>((f32(((_e318 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e318 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e318 >> u32(8u)) & 255u)) * 0.003921569f), _e339), vec4(_e339));
            }
            let _e344 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e344;
            phi_11531_ = true;
            break;
        }
    }
    let _e346 = phi_11529_;
    let _e348 = phi_11530_;
    let _e350 = phi_11531_;
    if !(_e350) {
        discard;
    }
    global_10 = _e348;
    global_11 = _e346;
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
