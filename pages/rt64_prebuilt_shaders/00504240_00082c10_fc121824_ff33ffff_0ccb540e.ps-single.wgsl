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

    let _e53 = global_5;
    let _e54 = global_6;
    let _e55 = global_7;
    let _e56 = global_8;
    switch i32(0u) {
        default: {
            let _e59 = dpdx(_e54);
            let _e60 = dpdy(_e54);
            if (_e53.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e65 = global_2.member[_e56].member_2;
            let _e69 = global.member[_e65].member_7;
            let _e73 = global.member[_e65].member_8;
            let _e77 = global.member[_e65].member_9;
            let _e81 = global.member[_e65].member_10;
            let _e82 = global_2.member[_e56].member_2;
            let _e86 = global_1.member[_e82].member;
            let _e90 = global_1.member[_e82].member_1;
            let _e94 = global_1.member[_e82].member_4;
            let _e98 = global_1.member[_e82].member_6;
            switch i32(0u) {
                default: {
                    let _e104 = ((_e54 * 1f) * vec2<f32>(_e69, _e73));
                    phi_3800_ = _e104;
                    if !(((_e98 & 2u) != 0u)) {
                        phi_3800_ = (round((_e104 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e110 = phi_3800_;
                    phi_3806_ = _e110;
                    if ((_e98 & 32u) != 0u) {
                        phi_3806_ = (_e110 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e115 = phi_3806_;
                    let _e119 = fma(_e115, _e90, ((vec2<f32>(_e77, _e81) * _e86) * vec2<f32>(-0.25f, -0.25f)));
                    let _e121 = ((_e98 & 16u) != 0u);
                    if _e121 {
                        let _e122 = _e94.xy;
                        let _e124 = (_e122 / _e90);
                        let _e127 = textureSampleGrad(global_3, global_4, (_e119 / _e122), (_e59 / _e124), (_e60 / _e124));
                        phi_6595_ = _e127;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e130 = phi_3923_;
                        let _e132 = phi_3925_;
                        let _e134 = phi_3927_;
                        local = _e132;
                        local_1 = _e130;
                        local_2 = _e132;
                        if (_e134 < select(1u, 2u, _e121)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e138 = vec2<i32>(floor(_e119));
                            let _e140 = vec2<i32>(_e94.xy);
                            let _e143 = (_e140.x - 1i);
                            let _e147 = (_e140.y - 1i);
                            let _e149 = (_e138 + vec2<i32>(0i, 1i));
                            let _e154 = (_e138 + vec2<i32>(1i, 0i));
                            let _e159 = (_e138 + vec2<i32>(1i, 1i));
                            let _e166 = textureLoad(global_3, vec3<i32>(clamp(_e138.x, 0i, _e143), clamp(_e138.y, 0i, _e147), 0i).xy, 0i);
                            let _e169 = textureLoad(global_3, vec3<i32>(clamp(_e149.x, 0i, _e143), clamp(_e149.y, 0i, _e147), 0i).xy, 0i);
                            let _e172 = textureLoad(global_3, vec3<i32>(clamp(_e154.x, 0i, _e143), clamp(_e154.y, 0i, _e147), 0i).xy, 0i);
                            let _e175 = textureLoad(global_3, vec3<i32>(clamp(_e159.x, 0i, _e143), clamp(_e159.y, 0i, _e147), 0i).xy, 0i);
                            let _e177 = (_e119 - vec2<f32>(_e138));
                            let _e195 = mix((mix(_e166, _e172, vec4(_e177.x)) + ((_e169 - _e166) * _e177.y)), (mix(_e175, _e169, vec4((1f - _e177.x))) + ((_e172 - _e175) * (1f - _e177.y))), vec4(step(1f, (_e177.x + _e177.y))));
                            let _e196 = vec4((_e134 == 0u));
                            phi_3923_ = select(_e195, _e130, _e196);
                            phi_3925_ = select(_e132, _e195, _e196);
                            phi_3927_ = (_e134 + 1u);
                        }
                    }
                    if !(_e121) {
                        let _e308 = local_2;
                        phi_6579_ = _e308;
                    } else {
                        let _e204 = local;
                        let _e206 = local_1;
                        phi_6579_ = mix(_e204, _e206, vec4(fract(f32())));
                    }
                    let _e209 = phi_6579_;
                    phi_6594_ = _e209;
                    if ((_e98 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e209.x, _e209.y, _e209.z, select(0f, 1f, ((i32((round((_e209.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e226 = phi_6594_;
                    phi_6595_ = _e226;
                    break;
                }
            }
            let _e228 = phi_6595_;
            let _e231 = fma(_e228.xyz, _e55.xyz, vec3<f32>(0f, 0f, 0f));
            let _e234 = fma(_e228.w, _e55.w, 0f);
            let _e237 = fma(2.0078433f, step(_e231.x, -0.50392157f), _e231.x);
            let _e243 = fma(2.0078433f, step(_e231.y, -0.50392157f), _e231.y);
            let _e249 = fma(2.0078433f, step(_e231.z, -0.50392157f), _e231.z);
            let _e254 = fma(2.0078433f, step(_e234, -0.50392157f), _e234);
            let _e257 = clamp(fma(-2.0078433f, step(1.5039216f, _e254), _e254), 0f, 1f);
            let _e258 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e237), _e237), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e243), _e243), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e249), _e249), 0f, 1f), _e257);
            let _e263 = vec4<f32>(_e258.x, _e258.y, _e258.z, _e257);
            let _e267 = global_2.member[_e56].member_4;
            phi_11533_ = _e263;
            if (_e267 > 0u) {
                let _e288 = (f32(((_e267 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e263, vec4<f32>((f32(((_e267 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e267 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e267 >> u32(8u)) & 255u)) * 0.003921569f), _e288), vec4(_e288));
            }
            let _e293 = phi_11533_;
            phi_11534_ = _e293;
            phi_11535_ = true;
            break;
        }
    }
    let _e295 = phi_11534_;
    let _e297 = phi_11535_;
    if !(_e297) {
        discard;
    }
    global_9 = _e295;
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
