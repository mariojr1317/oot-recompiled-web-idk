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

    let _e64 = global_6;
    let _e65 = global_7;
    let _e66 = global_8;
    let _e67 = global_9;
    switch i32(0u) {
        default: {
            let _e70 = dpdx(_e65);
            let _e71 = dpdy(_e65);
            let _e75 = global_3.member[_e67].member;
            if (_e64.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e80 = global_3.member[_e67].member_2;
            let _e84 = global_1.member[_e80].member_7;
            let _e88 = global_1.member[_e80].member_8;
            let _e92 = global_1.member[_e80].member_9;
            let _e96 = global_1.member[_e80].member_10;
            let _e97 = global_3.member[_e67].member_2;
            let _e101 = global_2.member[_e97].member;
            let _e105 = global_2.member[_e97].member_1;
            let _e109 = global_2.member[_e97].member_4;
            let _e113 = global_2.member[_e97].member_6;
            switch i32(0u) {
                default: {
                    let _e119 = ((_e65 * 1f) * vec2<f32>(_e84, _e88));
                    phi_3800_ = _e119;
                    if !(((_e113 & 2u) != 0u)) {
                        phi_3800_ = (round((_e119 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e125 = phi_3800_;
                    phi_3806_ = _e125;
                    if ((_e113 & 32u) != 0u) {
                        phi_3806_ = (_e125 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e130 = phi_3806_;
                    let _e134 = fma(_e130, _e105, ((vec2<f32>(_e92, _e96) * _e101) * vec2<f32>(-0.25f, -0.25f)));
                    let _e136 = ((_e113 & 16u) != 0u);
                    if _e136 {
                        let _e137 = _e109.xy;
                        let _e139 = (_e137 / _e105);
                        let _e142 = textureSampleGrad(global_4, global_5, (_e134 / _e137), (_e70 / _e139), (_e71 / _e139));
                        phi_6595_ = _e142;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e145 = phi_3923_;
                        let _e147 = phi_3925_;
                        let _e149 = phi_3927_;
                        local = _e147;
                        local_1 = _e145;
                        local_2 = _e147;
                        if (_e149 < select(1u, 2u, _e136)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e153 = vec2<i32>(floor(_e134));
                            let _e155 = vec2<i32>(_e109.xy);
                            let _e156 = (vec2<i32>(1i, 1i) * _e155);
                            let _e159 = (((_e153 % _e156) + _e156) % _e156);
                            let _e161 = (_e156 - vec2<i32>(1i, 1i));
                            let _e163 = select((_e161 - _e159), _e159, (_e159 < _e155));
                            let _e167 = ((((_e153 + vec2<i32>(0i, 1i)) % _e156) + _e156) % _e156);
                            let _e170 = select((_e161 - _e167), _e167, (_e167 < _e155));
                            let _e174 = ((((_e153 + vec2<i32>(1i, 0i)) % _e156) + _e156) % _e156);
                            let _e177 = select((_e161 - _e174), _e174, (_e174 < _e155));
                            let _e181 = ((((_e153 + vec2<i32>(1i, 1i)) % _e156) + _e156) % _e156);
                            let _e184 = select((_e161 - _e181), _e181, (_e181 < _e155));
                            let _e189 = textureLoad(global_4, vec3<i32>(_e163.x, _e163.y, 0i).xy, 0i);
                            let _e194 = textureLoad(global_4, vec3<i32>(_e170.x, _e170.y, 0i).xy, 0i);
                            let _e199 = textureLoad(global_4, vec3<i32>(_e177.x, _e177.y, 0i).xy, 0i);
                            let _e204 = textureLoad(global_4, vec3<i32>(_e184.x, _e184.y, 0i).xy, 0i);
                            let _e206 = (_e134 - vec2<f32>(_e153));
                            let _e224 = mix((mix(_e189, _e199, vec4(_e206.x)) + ((_e194 - _e189) * _e206.y)), (mix(_e204, _e194, vec4((1f - _e206.x))) + ((_e199 - _e204) * (1f - _e206.y))), vec4(step(1f, (_e206.x + _e206.y))));
                            let _e225 = vec4((_e149 == 0u));
                            phi_3923_ = select(_e224, _e145, _e225);
                            phi_3925_ = select(_e147, _e224, _e225);
                            phi_3927_ = (_e149 + 1u);
                        }
                    }
                    if !(_e136) {
                        let _e380 = local_2;
                        phi_6579_ = _e380;
                    } else {
                        let _e233 = local;
                        let _e235 = local_1;
                        phi_6579_ = mix(_e233, _e235, vec4(fract(f32())));
                    }
                    let _e238 = phi_6579_;
                    phi_6594_ = _e238;
                    if ((_e113 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e238.x, _e238.y, _e238.z, select(0f, 1f, ((i32((round((_e238.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e255 = phi_6594_;
                    phi_6595_ = _e255;
                    break;
                }
            }
            let _e257 = phi_6595_;
            let _e261 = global.member[_e75].member_3;
            let _e264 = fma(_e257.xyz, _e66.xyz, vec3<f32>(0f, 0f, 0f));
            let _e266 = fma(0f, 0f, _e257.w);
            let _e268 = fma(2.0078433f, step(_e266, -0.50392157f), _e266);
            let _e273 = fma(2.0078433f, step(_e264.x, -1.0039216f), _e264.x);
            let _e278 = fma(2.0078433f, step(_e264.y, -1.0039216f), _e264.y);
            let _e283 = fma(2.0078433f, step(_e264.z, -1.0039216f), _e264.z);
            let _e289 = fma(_e261.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e273), _e273), fma(-2.0078433f, step(1.0039216f, _e278), _e278), fma(-2.0078433f, step(1.0039216f, _e283), _e283), fma(-2.0078433f, step(1.5039216f, _e268), _e268)).xyz, vec3<f32>(0f, 0f, 0f));
            let _e292 = fma(2.0078433f, step(_e289.x, -0.50392157f), _e289.x);
            let _e298 = fma(2.0078433f, step(_e289.y, -0.50392157f), _e289.y);
            let _e304 = fma(2.0078433f, step(_e289.z, -0.50392157f), _e289.z);
            let _e312 = global.member[_e75].member_4;
            let _e323 = ((((_e312.xyz * _e66.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e292), _e292), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e298), _e298), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e304), _e304), 0f, 1f), f32()).xyz * (1f - _e66.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e327 = vec4<f32>(_e323.x, _e323.y, _e323.z, 1f);
            let _e333 = vec4<f32>(_e327.x, _e327.y, _e327.z, min(0.03137255f, 0.02745098f));
            let _e337 = global_3.member[_e67].member_4;
            phi_11528_ = _e333;
            if (_e337 > 0u) {
                let _e358 = (f32(((_e337 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e333, vec4<f32>((f32(((_e337 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e337 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e337 >> u32(8u)) & 255u)) * 0.003921569f), _e358), vec4(_e358));
            }
            let _e363 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e363;
            phi_11531_ = true;
            break;
        }
    }
    let _e365 = phi_11529_;
    let _e367 = phi_11530_;
    let _e369 = phi_11531_;
    if !(_e369) {
        discard;
    }
    global_10 = _e367;
    global_11 = _e365;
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
