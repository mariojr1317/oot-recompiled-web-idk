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

fn function_() {
    var phi_692_: vec2<f32>;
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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e57 = global_6;
    let _e58 = global_7;
    let _e59 = global_9;
    switch i32(0u) {
        default: {
            let _e62 = dpdx(_e58);
            let _e63 = dpdy(_e58);
            let _e67 = global_3.member[_e59].member;
            if (_e57.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e72 = global_3.member[_e59].member_9;
            let _e76 = global_3.member[_e59].member_10;
            let _e80 = global_3.member[_e59].member_11;
            let _e84 = global_3.member[_e59].member_12;
            phi_692_ = _e58;
            if (_e80 >= _e72) {
                phi_692_ = clamp(_e58, vec2<f32>(_e72, _e76), vec2<f32>(_e80, _e84));
            }
            let _e90 = phi_692_;
            let _e94 = global_3.member[_e59].member_2;
            let _e98 = global_1.member[_e94].member_7;
            let _e102 = global_1.member[_e94].member_8;
            let _e106 = global_1.member[_e94].member_9;
            let _e110 = global_1.member[_e94].member_10;
            let _e111 = global_3.member[_e59].member_2;
            let _e115 = global_2.member[_e111].member;
            let _e119 = global_2.member[_e111].member_1;
            let _e123 = global_2.member[_e111].member_4;
            let _e127 = global_2.member[_e111].member_6;
            switch i32(0u) {
                default: {
                    let _e133 = ((_e90 * 1f) * vec2<f32>(_e98, _e102));
                    phi_3800_ = _e133;
                    if !(((_e127 & 2u) != 0u)) {
                        phi_3800_ = (round((_e133 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e139 = phi_3800_;
                    phi_3806_ = _e139;
                    if ((_e127 & 32u) != 0u) {
                        phi_3806_ = (_e139 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e144 = phi_3806_;
                    let _e148 = fma(_e144, _e119, ((vec2<f32>(_e106, _e110) * _e115) * vec2<f32>(-0.25f, -0.25f)));
                    let _e150 = ((_e127 & 16u) != 0u);
                    if _e150 {
                        let _e151 = _e123.xy;
                        let _e153 = (_e151 / _e119);
                        let _e156 = textureSampleGrad(global_4, global_5, (_e148 / _e151), (_e62 / _e153), (_e63 / _e153));
                        phi_6595_ = _e156;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e159 = phi_3923_;
                        let _e161 = phi_3925_;
                        let _e163 = phi_3927_;
                        local = _e161;
                        local_1 = _e159;
                        local_2 = _e161;
                        if (_e163 < select(1u, 2u, _e150)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e167 = vec2<i32>(floor(_e148));
                            let _e169 = vec2<i32>(_e123.xy);
                            let _e172 = (_e169.x - 1i);
                            let _e176 = (_e169.y - 1i);
                            let _e178 = (_e167 + vec2<i32>(0i, 1i));
                            let _e183 = (_e167 + vec2<i32>(1i, 0i));
                            let _e188 = (_e167 + vec2<i32>(1i, 1i));
                            let _e195 = textureLoad(global_4, vec3<i32>(clamp(_e167.x, 0i, _e172), clamp(_e167.y, 0i, _e176), 0i).xy, 0i);
                            let _e198 = textureLoad(global_4, vec3<i32>(clamp(_e178.x, 0i, _e172), clamp(_e178.y, 0i, _e176), 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(clamp(_e183.x, 0i, _e172), clamp(_e183.y, 0i, _e176), 0i).xy, 0i);
                            let _e204 = textureLoad(global_4, vec3<i32>(clamp(_e188.x, 0i, _e172), clamp(_e188.y, 0i, _e176), 0i).xy, 0i);
                            let _e206 = (_e148 - vec2<f32>(_e167));
                            let _e224 = mix((mix(_e195, _e201, vec4(_e206.x)) + ((_e198 - _e195) * _e206.y)), (mix(_e204, _e198, vec4((1f - _e206.x))) + ((_e201 - _e204) * (1f - _e206.y))), vec4(step(1f, (_e206.x + _e206.y))));
                            let _e225 = vec4((_e163 == 0u));
                            phi_3923_ = select(_e224, _e159, _e225);
                            phi_3925_ = select(_e161, _e224, _e225);
                            phi_3927_ = (_e163 + 1u);
                        }
                    }
                    if !(_e150) {
                        let _e348 = local_2;
                        phi_6579_ = _e348;
                    } else {
                        let _e233 = local;
                        let _e235 = local_1;
                        phi_6579_ = mix(_e233, _e235, vec4(fract(f32())));
                    }
                    let _e238 = phi_6579_;
                    phi_6594_ = _e238;
                    if ((_e127 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e238.x, _e238.y, _e238.z, select(0f, 1f, ((i32((round((_e238.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e255 = phi_6594_;
                    phi_6595_ = _e255;
                    break;
                }
            }
            let _e257 = phi_6595_;
            let _e261 = global.member[_e67].member;
            let _e264 = fma(_e257.xyz, _e261.xyz, vec3<f32>(0f, 0f, 0f));
            let _e267 = fma(_e257.w, _e261.w, 0f);
            let _e270 = fma(2.0078433f, step(_e264.x, -0.50392157f), _e264.x);
            let _e276 = fma(2.0078433f, step(_e264.y, -0.50392157f), _e264.y);
            let _e282 = fma(2.0078433f, step(_e264.z, -0.50392157f), _e264.z);
            let _e287 = fma(2.0078433f, step(_e267, -0.50392157f), _e267);
            let _e290 = clamp(fma(-2.0078433f, step(1.5039216f, _e287), _e287), 0f, 1f);
            let _e295 = global.member[_e67].member_5[3i];
            if (_e290 < _e295) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e297 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e270), _e270), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e276), _e276), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e282), _e282), 0f, 1f), _e290);
            let _e302 = vec4<f32>(_e297.x, _e297.y, _e297.z, _e290);
            let _e306 = global_3.member[_e59].member_4;
            phi_11533_ = _e302;
            if (_e306 > 0u) {
                let _e327 = (f32(((_e306 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e302, vec4<f32>((f32(((_e306 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e306 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e306 >> u32(8u)) & 255u)) * 0.003921569f), _e327), vec4(_e327));
            }
            let _e332 = phi_11533_;
            phi_11534_ = _e332;
            phi_11535_ = true;
            break;
        }
    }
    let _e334 = phi_11534_;
    let _e336 = phi_11535_;
    if !(_e336) {
        discard;
    }
    global_10 = _e334;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_6 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    function_();
    let _e9 = global_10;
    return _e9;
}
