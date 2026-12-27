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

    let _e58 = global_6;
    let _e59 = global_7;
    let _e60 = global_9;
    switch i32(0u) {
        default: {
            let _e63 = dpdx(_e59);
            let _e64 = dpdy(_e59);
            let _e68 = global_3.member[_e60].member;
            if (_e58.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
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
                    let _e112 = ((_e59 * 1f) * vec2<f32>(_e77, _e81));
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
                            let _e151 = (_e148.x - 1i);
                            let _e155 = (_e148.y - 1i);
                            let _e157 = (_e146 + vec2<i32>(0i, 1i));
                            let _e162 = (_e146 + vec2<i32>(1i, 0i));
                            let _e167 = (_e146 + vec2<i32>(1i, 1i));
                            let _e174 = textureLoad(global_4, vec3<i32>(clamp(_e146.x, 0i, _e151), clamp(_e146.y, 0i, _e155), 0i).xy, 0i);
                            let _e177 = textureLoad(global_4, vec3<i32>(clamp(_e157.x, 0i, _e151), clamp(_e157.y, 0i, _e155), 0i).xy, 0i);
                            let _e180 = textureLoad(global_4, vec3<i32>(clamp(_e162.x, 0i, _e151), clamp(_e162.y, 0i, _e155), 0i).xy, 0i);
                            let _e183 = textureLoad(global_4, vec3<i32>(clamp(_e167.x, 0i, _e151), clamp(_e167.y, 0i, _e155), 0i).xy, 0i);
                            let _e185 = (_e127 - vec2<f32>(_e146));
                            let _e203 = mix((mix(_e174, _e180, vec4(_e185.x)) + ((_e177 - _e174) * _e185.y)), (mix(_e183, _e177, vec4((1f - _e185.x))) + ((_e180 - _e183) * (1f - _e185.y))), vec4(step(1f, (_e185.x + _e185.y))));
                            let _e204 = vec4((_e142 == 0u));
                            phi_3923_ = select(_e203, _e138, _e204);
                            phi_3925_ = select(_e140, _e203, _e204);
                            phi_3927_ = (_e142 + 1u);
                        }
                    }
                    if !(_e129) {
                        let _e347 = local_2;
                        phi_6579_ = _e347;
                    } else {
                        let _e212 = local;
                        let _e214 = local_1;
                        phi_6579_ = mix(_e212, _e214, vec4(fract(f32())));
                    }
                    let _e217 = phi_6579_;
                    phi_6594_ = _e217;
                    if ((_e106 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e217.x, _e217.y, _e217.z, select(0f, 1f, ((i32((round((_e217.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e234 = phi_6594_;
                    phi_6595_ = _e234;
                    break;
                }
            }
            let _e236 = phi_6595_;
            let _e240 = global.member[_e68].member;
            let _e243 = fma(_e236.xyz, _e240.xyz, vec3<f32>(0f, 0f, 0f));
            let _e245 = fma(0f, 0f, _e236.w);
            let _e247 = fma(2.0078433f, step(_e245, -0.50392157f), _e245);
            let _e249 = fma(-2.0078433f, step(1.5039216f, _e247), _e247);
            let _e252 = fma(2.0078433f, step(_e243.x, -0.50392157f), _e243.x);
            let _e257 = fma(2.0078433f, step(_e243.y, -0.50392157f), _e243.y);
            let _e262 = fma(2.0078433f, step(_e243.z, -0.50392157f), _e243.z);
            let _e267 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e252), _e252), fma(-2.0078433f, step(1.5039216f, _e257), _e257), fma(-2.0078433f, step(1.5039216f, _e262), _e262), _e249).xyz);
            let _e268 = fma(0f, 0f, _e249);
            let _e271 = fma(2.0078433f, step(_e267.x, -0.50392157f), _e267.x);
            let _e277 = fma(2.0078433f, step(_e267.y, -0.50392157f), _e267.y);
            let _e283 = fma(2.0078433f, step(_e267.z, -0.50392157f), _e267.z);
            let _e288 = fma(2.0078433f, step(_e268, -0.50392157f), _e268);
            let _e292 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e288), _e288), 0f, 1f));
            if (_e292 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e294 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e271), _e271), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e277), _e277), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e283), _e283), 0f, 1f), 1f);
            let _e300 = vec4<f32>(_e294.x, _e294.y, _e294.z, min(_e292, 0.02745098f));
            let _e304 = global_3.member[_e60].member_4;
            phi_11528_ = _e300;
            if (_e304 > 0u) {
                let _e325 = (f32(((_e304 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e300, vec4<f32>((f32(((_e304 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e304 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e304 >> u32(8u)) & 255u)) * 0.003921569f), _e325), vec4(_e325));
            }
            let _e330 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e330;
            phi_11531_ = true;
            break;
        }
    }
    let _e332 = phi_11529_;
    let _e334 = phi_11530_;
    let _e336 = phi_11531_;
    if !(_e336) {
        discard;
    }
    global_10 = _e334;
    global_11 = _e332;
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
