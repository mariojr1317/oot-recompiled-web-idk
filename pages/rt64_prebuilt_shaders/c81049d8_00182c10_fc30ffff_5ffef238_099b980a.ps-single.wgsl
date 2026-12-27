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
    let _e59 = global_8;
    let _e60 = global_9;
    switch i32(0u) {
        default: {
            let _e63 = dpdx(_e58);
            let _e64 = dpdy(_e58);
            let _e68 = global_3.member[_e60].member;
            if (_e57.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e73 = global_3.member[_e60].member_2;
            let _e77 = global_1.member[_e73].member_7;
            let _e81 = global_1.member[_e73].member_8;
            let _e85 = global_1.member[_e73].member_9;
            let _e89 = global_1.member[_e73].member_10;
            let _e90 = global_3.member[_e60].member_2;
            let _e94 = global_2.member[_e90].member;
            let _e98 = global_2.member[_e90].member_1;
            let _e102 = global_2.member[_e90].member_4;
            let _e106 = global_2.member[_e90].member_6;
            switch i32(0u) {
                default: {
                    let _e112 = ((_e58 * 1f) * vec2<f32>(_e77, _e81));
                    phi_3800_ = _e112;
                    if !(((_e106 & 2u) != 0u)) {
                        phi_3800_ = (round((_e112 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e118 = phi_3800_;
                    phi_3806_ = _e118;
                    if ((_e106 & 32u) != 0u) {
                        phi_3806_ = (_e118 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e123 = phi_3806_;
                    let _e127 = fma(_e123, _e98, ((vec2<f32>(_e85, _e89) * _e94) * vec2<f32>(-0.25f, -0.25f)));
                    let _e129 = ((_e106 & 16u) != 0u);
                    if _e129 {
                        let _e130 = _e102.xy;
                        let _e132 = (_e130 / _e98);
                        let _e135 = textureSampleGrad(global_4, global_5, (_e127 / _e130), (_e63 / _e132), (_e64 / _e132));
                        phi_6595_ = _e135;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e138 = phi_3923_;
                        let _e140 = phi_3925_;
                        let _e142 = phi_3927_;
                        local = _e140;
                        local_1 = _e138;
                        local_2 = _e140;
                        if (_e142 < select(1u, 2u, _e129)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e146 = vec2<i32>(floor(_e127));
                            let _e148 = vec2<i32>(_e102.xy);
                            let _e149 = (vec2<i32>(1i, 1i) * _e148);
                            let _e152 = (((_e146 % _e149) + _e149) % _e149);
                            let _e154 = (_e149 - vec2<i32>(1i, 1i));
                            let _e160 = (_e148.y - 1i);
                            let _e162 = (_e146 + vec2<i32>(0i, 1i));
                            let _e165 = (((_e162 % _e149) + _e149) % _e149);
                            let _e172 = (_e146 + vec2<i32>(1i, 0i));
                            let _e175 = (((_e172 % _e149) + _e149) % _e149);
                            let _e182 = (_e146 + vec2<i32>(1i, 1i));
                            let _e185 = (((_e182 % _e149) + _e149) % _e149);
                            let _e194 = textureLoad(global_4, vec3<i32>(select((_e154 - _e152), _e152, (_e152 < _e148)).x, clamp(_e146.y, 0i, _e160), 0i).xy, 0i);
                            let _e197 = textureLoad(global_4, vec3<i32>(select((_e154 - _e165), _e165, (_e165 < _e148)).x, clamp(_e162.y, 0i, _e160), 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(select((_e154 - _e175), _e175, (_e175 < _e148)).x, clamp(_e172.y, 0i, _e160), 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(select((_e154 - _e185), _e185, (_e185 < _e148)).x, clamp(_e182.y, 0i, _e160), 0i).xy, 0i);
                            let _e205 = (_e127 - vec2<f32>(_e146));
                            let _e223 = mix((mix(_e194, _e200, vec4(_e205.x)) + ((_e197 - _e194) * _e205.y)), (mix(_e203, _e197, vec4((1f - _e205.x))) + ((_e200 - _e203) * (1f - _e205.y))), vec4(step(1f, (_e205.x + _e205.y))));
                            let _e224 = vec4((_e142 == 0u));
                            phi_3923_ = select(_e223, _e138, _e224);
                            phi_3925_ = select(_e140, _e223, _e224);
                            phi_3927_ = (_e142 + 1u);
                        }
                    }
                    if !(_e129) {
                        let _e387 = local_2;
                        phi_6579_ = _e387;
                    } else {
                        let _e232 = local;
                        let _e234 = local_1;
                        phi_6579_ = mix(_e232, _e234, vec4(fract(f32())));
                    }
                    let _e237 = phi_6579_;
                    phi_6594_ = _e237;
                    if ((_e106 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e237.x, _e237.y, _e237.z, select(0f, 1f, ((i32((round((_e237.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e254 = phi_6594_;
                    phi_6595_ = _e254;
                    break;
                }
            }
            let _e256 = phi_6595_;
            let _e260 = global.member[_e68].member;
            let _e264 = global.member[_e68].member_3;
            let _e266 = _e264.xyz;
            let _e269 = fma((_e260.xyz - _e266), _e256.xyz, _e266);
            let _e271 = fma(0f, 0f, _e256.w);
            let _e273 = fma(2.0078433f, step(_e271, -0.50392157f), _e271);
            let _e275 = fma(-2.0078433f, step(1.5039216f, _e273), _e273);
            let _e278 = fma(2.0078433f, step(_e269.x, -0.50392157f), _e269.x);
            let _e283 = fma(2.0078433f, step(_e269.y, -0.50392157f), _e269.y);
            let _e288 = fma(2.0078433f, step(_e269.z, -0.50392157f), _e269.z);
            let _e293 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e278), _e278), fma(-2.0078433f, step(1.5039216f, _e283), _e283), fma(-2.0078433f, step(1.5039216f, _e288), _e288), _e275).xyz);
            let _e294 = fma(0f, 0f, _e275);
            let _e297 = fma(2.0078433f, step(_e293.x, -0.50392157f), _e293.x);
            let _e303 = fma(2.0078433f, step(_e293.y, -0.50392157f), _e293.y);
            let _e309 = fma(2.0078433f, step(_e293.z, -0.50392157f), _e293.z);
            let _e314 = fma(2.0078433f, step(_e294, -0.50392157f), _e294);
            let _e318 = clamp(fma(-2.0078433f, step(1.5039216f, _e314), _e314), 0f, 1f);
            let _e322 = global.member[_e68].member_4;
            let _e333 = ((((_e322.xyz * _e59.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e297), _e297), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e303), _e303), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e309), _e309), 0f, 1f), _e314).xyz * (1f - _e59.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e337 = vec4<f32>(_e333.x, _e333.y, _e333.z, _e318);
            let _e342 = vec4<f32>(_e337.x, _e337.y, _e337.z, _e318);
            let _e346 = global_3.member[_e60].member_4;
            phi_11533_ = _e342;
            if (_e346 > 0u) {
                let _e367 = (f32(((_e346 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e342, vec4<f32>((f32(((_e346 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e346 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e346 >> u32(8u)) & 255u)) * 0.003921569f), _e367), vec4(_e367));
            }
            let _e372 = phi_11533_;
            phi_11534_ = _e372;
            phi_11535_ = true;
            break;
        }
    }
    let _e374 = phi_11534_;
    let _e376 = phi_11535_;
    if !(_e376) {
        discard;
    }
    global_10 = _e374;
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
