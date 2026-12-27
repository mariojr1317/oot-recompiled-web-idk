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

    let _e56 = global_6;
    let _e57 = global_7;
    let _e58 = global_9;
    switch i32(0u) {
        default: {
            let _e61 = dpdx(_e57);
            let _e62 = dpdy(_e57);
            let _e66 = global_3.member[_e58].member;
            if (_e56.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e71 = global_3.member[_e58].member_9;
            let _e75 = global_3.member[_e58].member_10;
            let _e79 = global_3.member[_e58].member_11;
            let _e83 = global_3.member[_e58].member_12;
            phi_692_ = _e57;
            if (_e79 >= _e71) {
                phi_692_ = clamp(_e57, vec2<f32>(_e71, _e75), vec2<f32>(_e79, _e83));
            }
            let _e89 = phi_692_;
            let _e93 = global_3.member[_e58].member_2;
            let _e97 = global_1.member[_e93].member_7;
            let _e101 = global_1.member[_e93].member_8;
            let _e105 = global_1.member[_e93].member_9;
            let _e109 = global_1.member[_e93].member_10;
            let _e110 = global_3.member[_e58].member_2;
            let _e114 = global_2.member[_e110].member;
            let _e118 = global_2.member[_e110].member_1;
            let _e122 = global_2.member[_e110].member_4;
            let _e126 = global_2.member[_e110].member_6;
            switch i32(0u) {
                default: {
                    let _e132 = ((_e89 * 1f) * vec2<f32>(_e97, _e101));
                    phi_3800_ = _e132;
                    if !(((_e126 & 2u) != 0u)) {
                        phi_3800_ = (round((_e132 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e138 = phi_3800_;
                    phi_3806_ = _e138;
                    if ((_e126 & 32u) != 0u) {
                        phi_3806_ = (_e138 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e143 = phi_3806_;
                    let _e147 = fma(_e143, _e118, ((vec2<f32>(_e105, _e109) * _e114) * vec2<f32>(-0.25f, -0.25f)));
                    let _e149 = ((_e126 & 16u) != 0u);
                    if _e149 {
                        let _e150 = _e122.xy;
                        let _e152 = (_e150 / _e118);
                        let _e155 = textureSampleGrad(global_4, global_5, (_e147 / _e150), (_e61 / _e152), (_e62 / _e152));
                        phi_6595_ = _e155;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e158 = phi_3923_;
                        let _e160 = phi_3925_;
                        let _e162 = phi_3927_;
                        local = _e160;
                        local_1 = _e158;
                        local_2 = _e160;
                        if (_e162 < select(1u, 2u, _e149)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e166 = vec2<i32>(floor(_e147));
                            let _e168 = vec2<i32>(_e122.xy);
                            let _e171 = (_e168.x - 1i);
                            let _e175 = (_e168.y - 1i);
                            let _e177 = (_e166 + vec2<i32>(0i, 1i));
                            let _e182 = (_e166 + vec2<i32>(1i, 0i));
                            let _e187 = (_e166 + vec2<i32>(1i, 1i));
                            let _e194 = textureLoad(global_4, vec3<i32>(clamp(_e166.x, 0i, _e171), clamp(_e166.y, 0i, _e175), 0i).xy, 0i);
                            let _e197 = textureLoad(global_4, vec3<i32>(clamp(_e177.x, 0i, _e171), clamp(_e177.y, 0i, _e175), 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(clamp(_e182.x, 0i, _e171), clamp(_e182.y, 0i, _e175), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(clamp(_e187.x, 0i, _e171), clamp(_e187.y, 0i, _e175), 0i).xy, 0i);
                            let _e205 = (_e147 - vec2<f32>(_e166));
                            let _e223 = mix((mix(_e194, _e200, vec4(_e205.x)) + ((_e197 - _e194) * _e205.y)), (mix(_e203, _e197, vec4((1f - _e205.x))) + ((_e200 - _e203) * (1f - _e205.y))), vec4(step(1f, (_e205.x + _e205.y))));
                            let _e224 = vec4((_e162 == 0u));
                            phi_3923_ = select(_e223, _e158, _e224);
                            phi_3925_ = select(_e160, _e223, _e224);
                            phi_3927_ = (_e162 + 1u);
                        }
                    }
                    if !(_e149) {
                        let _e353 = local_2;
                        phi_6579_ = _e353;
                    } else {
                        let _e232 = local;
                        let _e234 = local_1;
                        phi_6579_ = mix(_e232, _e234, vec4(fract(f32())));
                    }
                    let _e237 = phi_6579_;
                    phi_6594_ = _e237;
                    if ((_e126 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e237.x, _e237.y, _e237.z, select(0f, 1f, ((i32((round((_e237.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e254 = phi_6594_;
                    phi_6595_ = _e254;
                    break;
                }
            }
            let _e256 = phi_6595_;
            let _e260 = global.member[_e66].member;
            let _e264 = global.member[_e66].member_3;
            let _e266 = _e264.xyz;
            let _e269 = fma((_e260.xyz - _e266), _e256.xyz, _e266);
            let _e272 = fma(_e256.w, _e260.w, 0f);
            let _e275 = fma(2.0078433f, step(_e269.x, -0.50392157f), _e269.x);
            let _e281 = fma(2.0078433f, step(_e269.y, -0.50392157f), _e269.y);
            let _e287 = fma(2.0078433f, step(_e269.z, -0.50392157f), _e269.z);
            let _e292 = fma(2.0078433f, step(_e272, -0.50392157f), _e272);
            let _e295 = clamp(fma(-2.0078433f, step(1.5039216f, _e292), _e292), 0f, 1f);
            let _e300 = global.member[_e66].member_5[3i];
            if (_e295 < _e300) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e302 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e275), _e275), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e281), _e281), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e287), _e287), 0f, 1f), _e295);
            let _e307 = vec4<f32>(_e302.x, _e302.y, _e302.z, _e295);
            let _e311 = global_3.member[_e58].member_4;
            phi_11533_ = _e307;
            if (_e311 > 0u) {
                let _e332 = (f32(((_e311 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e307, vec4<f32>((f32(((_e311 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e311 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e311 >> u32(8u)) & 255u)) * 0.003921569f), _e332), vec4(_e332));
            }
            let _e337 = phi_11533_;
            phi_11534_ = _e337;
            phi_11535_ = true;
            break;
        }
    }
    let _e339 = phi_11534_;
    let _e341 = phi_11535_;
    if !(_e341) {
        discard;
    }
    global_10 = _e339;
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
