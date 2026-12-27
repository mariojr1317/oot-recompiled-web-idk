enable dual_source_blending;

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

struct FragmentOutput {
    @location(0) @blend_src(0) member: vec4<f32>,
    @location(0) @blend_src(1) member_1: vec4<f32>,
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
    var phi_11528_: vec4<f32>;
    var phi_11529_: vec4<f32>;
    var phi_11530_: vec4<f32>;
    var phi_11531_: bool;
    var local_2: vec4<f32>;

    let _e56 = global_5;
    let _e57 = global_6;
    let _e58 = global_7;
    let _e59 = global_8;
    switch i32(0u) {
        default: {
            let _e62 = dpdx(_e57);
            let _e63 = dpdy(_e57);
            if (_e56.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e68 = global_2.member[_e59].member_2;
            let _e72 = global.member[_e68].member_7;
            let _e76 = global.member[_e68].member_8;
            let _e80 = global.member[_e68].member_9;
            let _e84 = global.member[_e68].member_10;
            let _e85 = global_2.member[_e59].member_2;
            let _e89 = global_1.member[_e85].member;
            let _e93 = global_1.member[_e85].member_1;
            let _e97 = global_1.member[_e85].member_4;
            let _e101 = global_1.member[_e85].member_6;
            switch i32(0u) {
                default: {
                    let _e107 = ((_e57 * 1f) * vec2<f32>(_e72, _e76));
                    phi_3800_ = _e107;
                    if !(((_e101 & 2u) != 0u)) {
                        phi_3800_ = (round((_e107 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e113 = phi_3800_;
                    phi_3806_ = _e113;
                    if ((_e101 & 32u) != 0u) {
                        phi_3806_ = (_e113 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e118 = phi_3806_;
                    let _e122 = fma(_e118, _e93, ((vec2<f32>(_e80, _e84) * _e89) * vec2<f32>(-0.25f, -0.25f)));
                    let _e124 = ((_e101 & 16u) != 0u);
                    if _e124 {
                        let _e125 = _e97.xy;
                        let _e127 = (_e125 / _e93);
                        let _e130 = textureSampleGrad(global_3, global_4, (_e122 / _e125), (_e62 / _e127), (_e63 / _e127));
                        phi_6595_ = _e130;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e133 = phi_3923_;
                        let _e135 = phi_3925_;
                        let _e137 = phi_3927_;
                        local = _e135;
                        local_1 = _e133;
                        local_2 = _e135;
                        if (_e137 < select(1u, 2u, _e124)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e141 = vec2<i32>(floor(_e122));
                            let _e143 = vec2<i32>(_e97.xy);
                            let _e144 = (vec2<i32>(1i, 1i) * _e143);
                            let _e147 = (((_e141 % _e144) + _e144) % _e144);
                            let _e149 = (_e144 - vec2<i32>(1i, 1i));
                            let _e151 = select((_e149 - _e147), _e147, (_e147 < _e143));
                            let _e155 = ((((_e141 + vec2<i32>(0i, 1i)) % _e144) + _e144) % _e144);
                            let _e158 = select((_e149 - _e155), _e155, (_e155 < _e143));
                            let _e162 = ((((_e141 + vec2<i32>(1i, 0i)) % _e144) + _e144) % _e144);
                            let _e165 = select((_e149 - _e162), _e162, (_e162 < _e143));
                            let _e169 = ((((_e141 + vec2<i32>(1i, 1i)) % _e144) + _e144) % _e144);
                            let _e172 = select((_e149 - _e169), _e169, (_e169 < _e143));
                            let _e177 = textureLoad(global_3, vec3<i32>(_e151.x, _e151.y, 0i).xy, 0i);
                            let _e182 = textureLoad(global_3, vec3<i32>(_e158.x, _e158.y, 0i).xy, 0i);
                            let _e187 = textureLoad(global_3, vec3<i32>(_e165.x, _e165.y, 0i).xy, 0i);
                            let _e192 = textureLoad(global_3, vec3<i32>(_e172.x, _e172.y, 0i).xy, 0i);
                            let _e194 = (_e122 - vec2<f32>(_e141));
                            let _e212 = mix((mix(_e177, _e187, vec4(_e194.x)) + ((_e182 - _e177) * _e194.y)), (mix(_e192, _e182, vec4((1f - _e194.x))) + ((_e187 - _e192) * (1f - _e194.y))), vec4(step(1f, (_e194.x + _e194.y))));
                            let _e213 = vec4((_e137 == 0u));
                            phi_3923_ = select(_e212, _e133, _e213);
                            phi_3925_ = select(_e135, _e212, _e213);
                            phi_3927_ = (_e137 + 1u);
                        }
                    }
                    if !(_e124) {
                        let _e355 = local_2;
                        phi_6579_ = _e355;
                    } else {
                        let _e221 = local;
                        let _e223 = local_1;
                        phi_6579_ = mix(_e221, _e223, vec4(fract(f32())));
                    }
                    let _e226 = phi_6579_;
                    phi_6594_ = _e226;
                    if ((_e101 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e226.x, _e226.y, _e226.z, select(0f, 1f, ((i32((round((_e226.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e243 = phi_6594_;
                    phi_6595_ = _e243;
                    break;
                }
            }
            let _e245 = phi_6595_;
            let _e246 = _e58.xyz;
            let _e249 = fma((vec3<f32>(1f, 1f, 1f) - _e246), _e245.xyz, _e246);
            let _e251 = fma(0f, 0f, _e245.w);
            let _e253 = fma(2.0078433f, step(_e251, -0.50392157f), _e251);
            let _e255 = fma(-2.0078433f, step(1.5039216f, _e253), _e253);
            let _e258 = fma(2.0078433f, step(_e249.x, -0.50392157f), _e249.x);
            let _e263 = fma(2.0078433f, step(_e249.y, -0.50392157f), _e249.y);
            let _e268 = fma(2.0078433f, step(_e249.z, -0.50392157f), _e249.z);
            let _e273 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e258), _e258), fma(-2.0078433f, step(1.5039216f, _e263), _e263), fma(-2.0078433f, step(1.5039216f, _e268), _e268), _e255).xyz);
            let _e274 = fma(0f, 0f, _e255);
            let _e277 = fma(2.0078433f, step(_e273.x, -0.50392157f), _e273.x);
            let _e283 = fma(2.0078433f, step(_e273.y, -0.50392157f), _e273.y);
            let _e289 = fma(2.0078433f, step(_e273.z, -0.50392157f), _e273.z);
            let _e294 = fma(2.0078433f, step(_e274, -0.50392157f), _e274);
            let _e297 = clamp(fma(-2.0078433f, step(1.5039216f, _e294), _e294), 0f, 1f);
            let _e298 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e277), _e277), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e283), _e283), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e289), _e289), 0f, 1f), _e297);
            let _e308 = vec4<f32>(_e298.x, _e298.y, _e298.z, 0f);
            let _e312 = global_2.member[_e59].member_4;
            phi_11528_ = _e308;
            if (_e312 > 0u) {
                let _e333 = (f32(((_e312 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e308, vec4<f32>((f32(((_e312 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e312 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e312 >> u32(8u)) & 255u)) * 0.003921569f), _e333), vec4(_e333));
            }
            let _e338 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e297);
            phi_11530_ = _e338;
            phi_11531_ = true;
            break;
        }
    }
    let _e340 = phi_11529_;
    let _e342 = phi_11530_;
    let _e344 = phi_11531_;
    if !(_e344) {
        discard;
    }
    global_9 = _e342;
    global_10 = _e340;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> FragmentOutput {
    global_5 = param;
    global_6 = param_1;
    global_7 = param_2;
    global_8 = param_3;
    function_();
    let _e10 = global_9;
    let _e11 = global_10;
    return FragmentOutput(_e10, _e11);
}
