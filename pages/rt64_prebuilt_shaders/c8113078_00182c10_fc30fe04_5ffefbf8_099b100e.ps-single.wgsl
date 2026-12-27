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
                        let _e374 = local_2;
                        phi_6579_ = _e374;
                    } else {
                        let _e232 = local;
                        let _e234 = local_1;
                        phi_6579_ = mix(_e232, _e234, vec4(fract(f32())));
                    }
                    let _e237 = phi_6579_;
                    phi_6595_ = _e237;
                    break;
                }
            }
            let _e239 = phi_6595_;
            let _e243 = global.member[_e68].member;
            let _e247 = global.member[_e68].member_3;
            let _e249 = _e247.xyz;
            let _e252 = fma((_e243.xyz - _e249), _e239.xyz, _e249);
            let _e254 = fma(0f, 0f, _e247.w);
            let _e256 = fma(2.0078433f, step(_e254, -0.50392157f), _e254);
            let _e258 = fma(-2.0078433f, step(1.5039216f, _e256), _e256);
            let _e261 = fma(2.0078433f, step(_e252.x, -0.50392157f), _e252.x);
            let _e266 = fma(2.0078433f, step(_e252.y, -0.50392157f), _e252.y);
            let _e271 = fma(2.0078433f, step(_e252.z, -0.50392157f), _e252.z);
            let _e277 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e261), _e261), fma(-2.0078433f, step(1.5039216f, _e266), _e266), fma(-2.0078433f, step(1.5039216f, _e271), _e271), _e258).xyz, _e59.xyz, vec3<f32>(0f, 0f, 0f));
            let _e278 = fma(0f, 0f, _e258);
            let _e281 = fma(2.0078433f, step(_e277.x, -0.50392157f), _e277.x);
            let _e287 = fma(2.0078433f, step(_e277.y, -0.50392157f), _e277.y);
            let _e293 = fma(2.0078433f, step(_e277.z, -0.50392157f), _e277.z);
            let _e298 = fma(2.0078433f, step(_e278, -0.50392157f), _e278);
            let _e303 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e298), _e298), 0f, 1f));
            if (_e303 < 0.003921569f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e308 = global.member[_e68].member_4;
            let _e319 = ((((_e308.xyz * _e59.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e281), _e281), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e287), _e287), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e293), _e293), 0f, 1f), _e298).xyz * (1f - _e59.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e323 = vec4<f32>(_e319.x, _e319.y, _e319.z, 1f);
            let _e329 = vec4<f32>(_e323.x, _e323.y, _e323.z, min(_e303, 0.02745098f));
            let _e333 = global_3.member[_e60].member_4;
            phi_11533_ = _e329;
            if (_e333 > 0u) {
                let _e354 = (f32(((_e333 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e329, vec4<f32>((f32(((_e333 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e333 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e333 >> u32(8u)) & 255u)) * 0.003921569f), _e354), vec4(_e354));
            }
            let _e359 = phi_11533_;
            phi_11534_ = _e359;
            phi_11535_ = true;
            break;
        }
    }
    let _e361 = phi_11534_;
    let _e363 = phi_11535_;
    if !(_e363) {
        discard;
    }
    global_10 = _e361;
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
