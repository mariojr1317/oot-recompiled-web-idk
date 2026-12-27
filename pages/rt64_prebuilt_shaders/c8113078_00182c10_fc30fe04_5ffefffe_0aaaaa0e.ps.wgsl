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

    let _e61 = global_6;
    let _e62 = global_7;
    let _e63 = global_8;
    let _e64 = global_9;
    switch i32(0u) {
        default: {
            let _e67 = dpdx(_e62);
            let _e68 = dpdy(_e62);
            let _e72 = global_3.member[_e64].member;
            if (_e61.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e77 = global_3.member[_e64].member_2;
            let _e81 = global_1.member[_e77].member_7;
            let _e85 = global_1.member[_e77].member_8;
            let _e89 = global_1.member[_e77].member_9;
            let _e93 = global_1.member[_e77].member_10;
            let _e94 = global_3.member[_e64].member_2;
            let _e98 = global_2.member[_e94].member;
            let _e102 = global_2.member[_e94].member_1;
            let _e106 = global_2.member[_e94].member_4;
            let _e110 = global_2.member[_e94].member_6;
            switch i32(0u) {
                default: {
                    let _e116 = ((_e62 * 1f) * vec2<f32>(_e81, _e85));
                    phi_3800_ = _e116;
                    if !(((_e110 & 2u) != 0u)) {
                        phi_3800_ = (round((_e116 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e122 = phi_3800_;
                    phi_3806_ = _e122;
                    if ((_e110 & 32u) != 0u) {
                        phi_3806_ = (_e122 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e127 = phi_3806_;
                    let _e131 = fma(_e127, _e102, ((vec2<f32>(_e89, _e93) * _e98) * vec2<f32>(-0.25f, -0.25f)));
                    let _e133 = ((_e110 & 16u) != 0u);
                    if _e133 {
                        let _e134 = _e106.xy;
                        let _e136 = (_e134 / _e102);
                        let _e139 = textureSampleGrad(global_4, global_5, (_e131 / _e134), (_e67 / _e136), (_e68 / _e136));
                        phi_6595_ = _e139;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e142 = phi_3923_;
                        let _e144 = phi_3925_;
                        let _e146 = phi_3927_;
                        local = _e144;
                        local_1 = _e142;
                        local_2 = _e144;
                        if (_e146 < select(1u, 2u, _e133)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e150 = vec2<i32>(floor(_e131));
                            let _e152 = vec2<i32>(_e106.xy);
                            let _e153 = (vec2<i32>(2i, 2i) * _e152);
                            let _e156 = (((_e150 % _e153) + _e153) % _e153);
                            let _e158 = (_e153 - vec2<i32>(1i, 1i));
                            let _e160 = select((_e158 - _e156), _e156, (_e156 < _e152));
                            let _e164 = ((((_e150 + vec2<i32>(0i, 1i)) % _e153) + _e153) % _e153);
                            let _e167 = select((_e158 - _e164), _e164, (_e164 < _e152));
                            let _e171 = ((((_e150 + vec2<i32>(1i, 0i)) % _e153) + _e153) % _e153);
                            let _e174 = select((_e158 - _e171), _e171, (_e171 < _e152));
                            let _e178 = ((((_e150 + vec2<i32>(1i, 1i)) % _e153) + _e153) % _e153);
                            let _e181 = select((_e158 - _e178), _e178, (_e178 < _e152));
                            let _e186 = textureLoad(global_4, vec3<i32>(_e160.x, _e160.y, 0i).xy, 0i);
                            let _e191 = textureLoad(global_4, vec3<i32>(_e167.x, _e167.y, 0i).xy, 0i);
                            let _e196 = textureLoad(global_4, vec3<i32>(_e174.x, _e174.y, 0i).xy, 0i);
                            let _e201 = textureLoad(global_4, vec3<i32>(_e181.x, _e181.y, 0i).xy, 0i);
                            let _e203 = (_e131 - vec2<f32>(_e150));
                            let _e221 = mix((mix(_e186, _e196, vec4(_e203.x)) + ((_e191 - _e186) * _e203.y)), (mix(_e201, _e191, vec4((1f - _e203.x))) + ((_e196 - _e201) * (1f - _e203.y))), vec4(step(1f, (_e203.x + _e203.y))));
                            let _e222 = vec4((_e146 == 0u));
                            phi_3923_ = select(_e221, _e142, _e222);
                            phi_3925_ = select(_e144, _e221, _e222);
                            phi_3927_ = (_e146 + 1u);
                        }
                    }
                    if !(_e133) {
                        let _e368 = local_2;
                        phi_6579_ = _e368;
                    } else {
                        let _e230 = local;
                        let _e232 = local_1;
                        phi_6579_ = mix(_e230, _e232, vec4(fract(f32())));
                    }
                    let _e235 = phi_6579_;
                    phi_6595_ = _e235;
                    break;
                }
            }
            let _e237 = phi_6595_;
            let _e241 = global.member[_e72].member;
            let _e245 = global.member[_e72].member_3;
            let _e247 = _e245.xyz;
            let _e250 = fma((_e241.xyz - _e247), _e237.xyz, _e247);
            let _e253 = fma(2.0078433f, step(_e250.x, -0.50392157f), _e250.x);
            let _e258 = fma(2.0078433f, step(_e250.y, -0.50392157f), _e250.y);
            let _e263 = fma(2.0078433f, step(_e250.z, -0.50392157f), _e250.z);
            let _e269 = fma(vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e253), _e253), fma(-2.0078433f, step(1.5039216f, _e258), _e258), fma(-2.0078433f, step(1.5039216f, _e263), _e263), f32()).xyz, _e63.xyz, vec3<f32>(0f, 0f, 0f));
            let _e270 = fma(0f, 0f, 1f);
            let _e273 = fma(2.0078433f, step(_e269.x, -0.50392157f), _e269.x);
            let _e279 = fma(2.0078433f, step(_e269.y, -0.50392157f), _e269.y);
            let _e285 = fma(2.0078433f, step(_e269.z, -0.50392157f), _e269.z);
            let _e290 = fma(2.0078433f, step(_e270, -0.50392157f), _e270);
            let _e295 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e290), _e290), 0f, 1f));
            if (_e295 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e300 = global.member[_e72].member_4;
            let _e311 = ((((_e300.xyz * _e63.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e273), _e273), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e279), _e279), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e285), _e285), 0f, 1f), _e290).xyz * (1f - _e63.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e315 = vec4<f32>(_e311.x, _e311.y, _e311.z, 1f);
            let _e321 = vec4<f32>(_e315.x, _e315.y, _e315.z, min(_e295, 0.02745098f));
            let _e325 = global_3.member[_e64].member_4;
            phi_11528_ = _e321;
            if (_e325 > 0u) {
                let _e346 = (f32(((_e325 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e321, vec4<f32>((f32(((_e325 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e325 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e325 >> u32(8u)) & 255u)) * 0.003921569f), _e346), vec4(_e346));
            }
            let _e351 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e351;
            phi_11531_ = true;
            break;
        }
    }
    let _e353 = phi_11529_;
    let _e355 = phi_11530_;
    let _e357 = phi_11531_;
    if !(_e357) {
        discard;
    }
    global_10 = _e355;
    global_11 = _e353;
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
