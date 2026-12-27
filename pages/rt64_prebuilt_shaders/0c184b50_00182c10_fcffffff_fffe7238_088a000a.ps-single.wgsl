struct type_8 {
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

struct type_10 {
    member: array<type_8>,
}

struct type_14 {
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

struct type_16 {
    member: array<type_14>,
}

struct type_18 {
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

struct type_20 {
    member: array<type_18>,
}

@group(0) @binding(3)
var<storage> global: type_10;
@group(0) @binding(4)
var<storage> global_1: type_16;
@group(0) @binding(5)
var<storage> global_2: type_20;
@group(1) @binding(0)
var global_3: texture_2d<f32>;
@group(1) @binding(8)
var global_4: sampler;
var<private> global_5: vec4<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: u32;
var<private> global_9: vec4<f32>;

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
    var phi_11533_: vec4<f32>;
    var phi_11534_: vec4<f32>;
    var phi_11535_: bool;
    var local_2: vec4<f32>;

    let _e54 = global_5;
    let _e55 = global_6;
    let _e56 = global_7;
    let _e57 = global_8;
    switch i32(0u) {
        default: {
            let _e60 = dpdx(_e55);
            let _e61 = dpdy(_e55);
            if (_e54.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e66 = global_2.member[_e57].member_2;
            let _e70 = global.member[_e66].member_7;
            let _e74 = global.member[_e66].member_8;
            let _e78 = global.member[_e66].member_9;
            let _e82 = global.member[_e66].member_10;
            let _e83 = global_2.member[_e57].member_2;
            let _e87 = global_1.member[_e83].member;
            let _e91 = global_1.member[_e83].member_1;
            let _e95 = global_1.member[_e83].member_4;
            let _e99 = global_1.member[_e83].member_6;
            switch i32(0u) {
                default: {
                    let _e105 = ((_e55 * 1f) * vec2<f32>(_e70, _e74));
                    phi_3800_ = _e105;
                    if !(((_e99 & 2u) != 0u)) {
                        phi_3800_ = (round((_e105 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e111 = phi_3800_;
                    phi_3806_ = _e111;
                    if ((_e99 & 32u) != 0u) {
                        phi_3806_ = (_e111 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e116 = phi_3806_;
                    let _e120 = fma(_e116, _e91, ((vec2<f32>(_e78, _e82) * _e87) * vec2<f32>(-0.25f, -0.25f)));
                    let _e122 = ((_e99 & 16u) != 0u);
                    if _e122 {
                        let _e123 = _e95.xy;
                        let _e125 = (_e123 / _e91);
                        let _e128 = textureSampleGrad(global_3, global_4, (_e120 / _e123), (_e60 / _e125), (_e61 / _e125));
                        phi_6595_ = _e128;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e131 = phi_3923_;
                        let _e133 = phi_3925_;
                        let _e135 = phi_3927_;
                        local = _e133;
                        local_1 = _e131;
                        local_2 = _e133;
                        if (_e135 < select(1u, 2u, _e122)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e139 = vec2<i32>(floor(_e120));
                            let _e141 = vec2<i32>(_e95.xy);
                            let _e142 = (vec2<i32>(1i, 1i) * _e141);
                            let _e145 = (((_e139 % _e142) + _e142) % _e142);
                            let _e147 = (_e142 - vec2<i32>(1i, 1i));
                            let _e149 = select((_e147 - _e145), _e145, (_e145 < _e141));
                            let _e153 = ((((_e139 + vec2<i32>(0i, 1i)) % _e142) + _e142) % _e142);
                            let _e156 = select((_e147 - _e153), _e153, (_e153 < _e141));
                            let _e160 = ((((_e139 + vec2<i32>(1i, 0i)) % _e142) + _e142) % _e142);
                            let _e163 = select((_e147 - _e160), _e160, (_e160 < _e141));
                            let _e167 = ((((_e139 + vec2<i32>(1i, 1i)) % _e142) + _e142) % _e142);
                            let _e170 = select((_e147 - _e167), _e167, (_e167 < _e141));
                            let _e175 = textureLoad(global_3, vec3<i32>(_e149.x, _e149.y, 0i).xy, 0i);
                            let _e180 = textureLoad(global_3, vec3<i32>(_e156.x, _e156.y, 0i).xy, 0i);
                            let _e185 = textureLoad(global_3, vec3<i32>(_e163.x, _e163.y, 0i).xy, 0i);
                            let _e190 = textureLoad(global_3, vec3<i32>(_e170.x, _e170.y, 0i).xy, 0i);
                            let _e192 = (_e120 - vec2<f32>(_e139));
                            let _e210 = mix((mix(_e175, _e185, vec4(_e192.x)) + ((_e180 - _e175) * _e192.y)), (mix(_e190, _e180, vec4((1f - _e192.x))) + ((_e185 - _e190) * (1f - _e192.y))), vec4(step(1f, (_e192.x + _e192.y))));
                            let _e211 = vec4((_e135 == 0u));
                            phi_3923_ = select(_e210, _e131, _e211);
                            phi_3925_ = select(_e133, _e210, _e211);
                            phi_3927_ = (_e135 + 1u);
                        }
                    }
                    if !(_e122) {
                        let _e344 = local_2;
                        phi_6579_ = _e344;
                    } else {
                        let _e219 = local;
                        let _e221 = local_1;
                        phi_6579_ = mix(_e219, _e221, vec4(fract(f32())));
                    }
                    let _e224 = phi_6579_;
                    phi_6594_ = _e224;
                    if ((_e99 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(vec4<f32>().x, vec4<f32>().y, vec4<f32>().z, select(0f, 1f, ((i32((round((_e224.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e241 = phi_6594_;
                    phi_6595_ = _e241;
                    break;
                }
            }
            let _e243 = phi_6595_;
            let _e245 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e56.xyz);
            let _e247 = fma(0f, 0f, _e243.w);
            let _e249 = fma(2.0078433f, step(_e247, -0.50392157f), _e247);
            let _e251 = fma(-2.0078433f, step(1.5039216f, _e249), _e249);
            let _e254 = fma(2.0078433f, step(_e245.x, -0.50392157f), _e245.x);
            let _e259 = fma(2.0078433f, step(_e245.y, -0.50392157f), _e245.y);
            let _e264 = fma(2.0078433f, step(_e245.z, -0.50392157f), _e245.z);
            let _e269 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e254), _e254), fma(-2.0078433f, step(1.5039216f, _e259), _e259), fma(-2.0078433f, step(1.5039216f, _e264), _e264), _e251).xyz);
            let _e270 = fma(0f, 0f, _e251);
            let _e273 = fma(2.0078433f, step(_e269.x, -0.50392157f), _e269.x);
            let _e279 = fma(2.0078433f, step(_e269.y, -0.50392157f), _e269.y);
            let _e285 = fma(2.0078433f, step(_e269.z, -0.50392157f), _e269.z);
            let _e290 = fma(2.0078433f, step(_e270, -0.50392157f), _e270);
            let _e293 = clamp(fma(-2.0078433f, step(1.5039216f, _e290), _e290), 0f, 1f);
            let _e294 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e273), _e273), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e279), _e279), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e285), _e285), 0f, 1f), _e293);
            let _e299 = vec4<f32>(_e294.x, _e294.y, _e294.z, _e293);
            let _e303 = global_2.member[_e57].member_4;
            phi_11533_ = _e299;
            if (_e303 > 0u) {
                let _e324 = (f32(((_e303 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e299, vec4<f32>((f32(((_e303 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e303 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e303 >> u32(8u)) & 255u)) * 0.003921569f), _e324), vec4(_e324));
            }
            let _e329 = phi_11533_;
            phi_11534_ = _e329;
            phi_11535_ = true;
            break;
        }
    }
    let _e331 = phi_11534_;
    let _e333 = phi_11535_;
    if !(_e333) {
        discard;
    }
    global_9 = _e331;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e9 = global_9;
    return _e9;
}
