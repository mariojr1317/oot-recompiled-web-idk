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
    var phi_3833_: vec2<f32>;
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

    let _e53 = global_6;
    let _e54 = global_7;
    let _e55 = global_9;
    switch i32(0u) {
        default: {
            let _e58 = dpdx(_e54);
            let _e59 = dpdy(_e54);
            let _e63 = global_3.member[_e55].member;
            if (_e53.z > 0.9980469f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e68 = global_3.member[_e55].member_2;
            let _e72 = global_1.member[_e68].member_7;
            let _e76 = global_1.member[_e68].member_8;
            let _e80 = global_1.member[_e68].member_9;
            let _e84 = global_1.member[_e68].member_10;
            let _e85 = global_3.member[_e55].member_2;
            let _e89 = global_2.member[_e85].member;
            let _e93 = global_2.member[_e85].member_1;
            let _e97 = global_2.member[_e85].member_4;
            let _e101 = global_2.member[_e85].member_6;
            let _e103 = ((_e101 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e107 = ((_e54 * 1f) * vec2<f32>(_e72, _e76));
                    phi_3800_ = _e107;
                    if !(_e103) {
                        phi_3800_ = (round((_e107 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e113 = phi_3800_;
                    phi_3806_ = _e113;
                    if ((_e101 & 32u) != 0u) {
                        phi_3806_ = (_e113 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e118 = phi_3806_;
                    let _e122 = fma(_e118, _e93, ((vec2<f32>(_e80, _e84) * _e89) * vec2<f32>(-0.25f, -0.25f)));
                    phi_3833_ = _e122;
                    if _e103 {
                        phi_3833_ = (round((_e122 * 8f)) * vec2<f32>(0.125f, 0.125f));
                    }
                    let _e127 = phi_3833_;
                    let _e129 = ((_e101 & 16u) != 0u);
                    if _e129 {
                        let _e130 = _e97.xy;
                        let _e132 = (_e130 / _e93);
                        let _e135 = textureSampleGrad(global_4, global_5, (_e127 / _e130), (_e58 / _e132), (_e59 / _e132));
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
                            let _e148 = vec2<i32>(_e97.xy);
                            let _e159 = textureLoad(global_4, vec3<i32>(clamp(_e146.x, 0i, (_e148.x - 1i)), clamp(_e146.y, 0i, (_e148.y - 1i)), 0i).xy, 0i);
                            let _e160 = vec4((_e142 == 0u));
                            phi_3923_ = select(_e159, _e138, _e160);
                            phi_3925_ = select(_e140, _e159, _e160);
                            phi_3927_ = (_e142 + 1u);
                        }
                    }
                    if !(_e129) {
                        let _e277 = local_2;
                        phi_6579_ = _e277;
                    } else {
                        let _e168 = local;
                        let _e170 = local_1;
                        phi_6579_ = mix(_e168, _e170, vec4(fract(f32())));
                    }
                    let _e173 = phi_6579_;
                    phi_6594_ = _e173;
                    if ((_e101 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e173.x, _e173.y, _e173.z, select(0f, 1f, ((i32((round((_e173.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e190 = phi_6594_;
                    phi_6595_ = _e190;
                    break;
                }
            }
            let _e192 = phi_6595_;
            let _e196 = global.member[_e63].member;
            let _e199 = fma(_e192.xyz, _e196.xyz, vec3<f32>(0f, 0f, 0f));
            let _e202 = fma(_e192.w, _e196.w, 0f);
            let _e205 = fma(2.0078433f, step(_e199.x, -0.50392157f), _e199.x);
            let _e211 = fma(2.0078433f, step(_e199.y, -0.50392157f), _e199.y);
            let _e217 = fma(2.0078433f, step(_e199.z, -0.50392157f), _e199.z);
            let _e222 = fma(2.0078433f, step(_e202, -0.50392157f), _e202);
            let _e225 = clamp(fma(-2.0078433f, step(1.5039216f, _e222), _e222), 0f, 1f);
            let _e226 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e205), _e205), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e211), _e211), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e217), _e217), 0f, 1f), _e225);
            let _e231 = vec4<f32>(_e226.x, _e226.y, _e226.z, _e225);
            let _e235 = global_3.member[_e55].member_4;
            phi_11533_ = _e231;
            if (_e235 > 0u) {
                let _e256 = (f32(((_e235 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e231, vec4<f32>((f32(((_e235 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e235 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e235 >> u32(8u)) & 255u)) * 0.003921569f), _e256), vec4(_e256));
            }
            let _e261 = phi_11533_;
            phi_11534_ = _e261;
            phi_11535_ = true;
            break;
        }
    }
    let _e263 = phi_11534_;
    let _e265 = phi_11535_;
    if !(_e265) {
        discard;
    }
    global_10 = _e263;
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
