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

    let _e62 = global_6;
    let _e63 = global_7;
    let _e64 = global_8;
    let _e65 = global_9;
    switch i32(0u) {
        default: {
            let _e68 = dpdx(_e63);
            let _e69 = dpdy(_e63);
            let _e73 = global_3.member[_e65].member;
            if (_e62.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e78 = global_3.member[_e65].member_2;
            let _e82 = global_1.member[_e78].member_7;
            let _e86 = global_1.member[_e78].member_8;
            let _e90 = global_1.member[_e78].member_9;
            let _e94 = global_1.member[_e78].member_10;
            let _e95 = global_3.member[_e65].member_2;
            let _e99 = global_2.member[_e95].member;
            let _e103 = global_2.member[_e95].member_1;
            let _e107 = global_2.member[_e95].member_4;
            let _e111 = global_2.member[_e95].member_6;
            switch i32(0u) {
                default: {
                    let _e117 = ((_e63 * 1f) * vec2<f32>(_e82, _e86));
                    phi_3800_ = _e117;
                    if !(((_e111 & 2u) != 0u)) {
                        phi_3800_ = (round((_e117 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e123 = phi_3800_;
                    phi_3806_ = _e123;
                    if ((_e111 & 32u) != 0u) {
                        phi_3806_ = (_e123 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e128 = phi_3806_;
                    let _e132 = fma(_e128, _e103, ((vec2<f32>(_e90, _e94) * _e99) * vec2<f32>(-0.25f, -0.25f)));
                    let _e134 = ((_e111 & 16u) != 0u);
                    if _e134 {
                        let _e135 = _e107.xy;
                        let _e137 = (_e135 / _e103);
                        let _e140 = textureSampleGrad(global_4, global_5, (_e132 / _e135), (_e68 / _e137), (_e69 / _e137));
                        phi_6595_ = _e140;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e143 = phi_3923_;
                        let _e145 = phi_3925_;
                        let _e147 = phi_3927_;
                        local = _e145;
                        local_1 = _e143;
                        local_2 = _e145;
                        if (_e147 < select(1u, 2u, _e134)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e151 = vec2<i32>(floor(_e132));
                            let _e153 = vec2<i32>(_e107.xy);
                            let _e156 = (_e153.x - 1i);
                            let _e160 = (_e153.y - 1i);
                            let _e162 = (_e151 + vec2<i32>(0i, 1i));
                            let _e167 = (_e151 + vec2<i32>(1i, 0i));
                            let _e172 = (_e151 + vec2<i32>(1i, 1i));
                            let _e179 = textureLoad(global_4, vec3<i32>(clamp(_e151.x, 0i, _e156), clamp(_e151.y, 0i, _e160), 0i).xy, 0i);
                            let _e182 = textureLoad(global_4, vec3<i32>(clamp(_e162.x, 0i, _e156), clamp(_e162.y, 0i, _e160), 0i).xy, 0i);
                            let _e185 = textureLoad(global_4, vec3<i32>(clamp(_e167.x, 0i, _e156), clamp(_e167.y, 0i, _e160), 0i).xy, 0i);
                            let _e188 = textureLoad(global_4, vec3<i32>(clamp(_e172.x, 0i, _e156), clamp(_e172.y, 0i, _e160), 0i).xy, 0i);
                            let _e190 = (_e132 - vec2<f32>(_e151));
                            let _e208 = mix((mix(_e179, _e185, vec4(_e190.x)) + ((_e182 - _e179) * _e190.y)), (mix(_e188, _e182, vec4((1f - _e190.x))) + ((_e185 - _e188) * (1f - _e190.y))), vec4(step(1f, (_e190.x + _e190.y))));
                            let _e209 = vec4((_e147 == 0u));
                            phi_3923_ = select(_e208, _e143, _e209);
                            phi_3925_ = select(_e145, _e208, _e209);
                            phi_3927_ = (_e147 + 1u);
                        }
                    }
                    if !(_e134) {
                        let _e371 = local_2;
                        phi_6579_ = _e371;
                    } else {
                        let _e217 = local;
                        let _e219 = local_1;
                        phi_6579_ = mix(_e217, _e219, vec4(fract(f32())));
                    }
                    let _e222 = phi_6579_;
                    phi_6594_ = _e222;
                    if ((_e111 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e222.x, _e222.y, _e222.z, select(0f, 1f, ((i32((round((_e222.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e239 = phi_6594_;
                    phi_6595_ = _e239;
                    break;
                }
            }
            let _e241 = phi_6595_;
            let _e245 = global.member[_e73].member;
            let _e247 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), _e241.xyz);
            let _e249 = fma(0f, 0f, _e241.w);
            let _e251 = fma(2.0078433f, step(_e249, -0.50392157f), _e249);
            let _e253 = fma(-2.0078433f, step(1.5039216f, _e251), _e251);
            let _e256 = fma(2.0078433f, step(_e247.x, -1.0039216f), _e247.x);
            let _e261 = fma(2.0078433f, step(_e247.y, -1.0039216f), _e247.y);
            let _e266 = fma(2.0078433f, step(_e247.z, -1.0039216f), _e247.z);
            let _e272 = fma(_e245.xyz, vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e256), _e256), fma(-2.0078433f, step(1.0039216f, _e261), _e261), fma(-2.0078433f, step(1.0039216f, _e266), _e266), _e253).xyz, vec3<f32>(0f, 0f, 0f));
            let _e273 = fma(0f, 0f, _e253);
            let _e276 = fma(2.0078433f, step(_e272.x, -0.50392157f), _e272.x);
            let _e282 = fma(2.0078433f, step(_e272.y, -0.50392157f), _e272.y);
            let _e288 = fma(2.0078433f, step(_e272.z, -0.50392157f), _e272.z);
            let _e293 = fma(2.0078433f, step(_e273, -0.50392157f), _e273);
            let _e298 = (0.03137255f * clamp(fma(-2.0078433f, step(1.5039216f, _e293), _e293), 0f, 1f));
            if (_e298 < 0.003921569f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e303 = global.member[_e73].member_4;
            let _e314 = ((((_e303.xyz * _e64.w) + (vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e276), _e276), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e282), _e282), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e288), _e288), 0f, 1f), _e293).xyz * (1f - _e64.w))) % vec3<f32>(1.0313725f, 1.0313725f, 1.0313725f)) / vec3(max(1f, 0.003921569f)));
            let _e318 = vec4<f32>(_e314.x, _e314.y, _e314.z, 1f);
            let _e324 = vec4<f32>(_e318.x, _e318.y, _e318.z, min(_e298, 0.02745098f));
            let _e328 = global_3.member[_e65].member_4;
            phi_11528_ = _e324;
            if (_e328 > 0u) {
                let _e349 = (f32(((_e328 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e324, vec4<f32>((f32(((_e328 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e328 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e328 >> u32(8u)) & 255u)) * 0.003921569f), _e349), vec4(_e349));
            }
            let _e354 = phi_11528_;
            phi_11529_ = vec4<f32>(1f, 1f, 1f, 1f);
            phi_11530_ = _e354;
            phi_11531_ = true;
            break;
        }
    }
    let _e356 = phi_11529_;
    let _e358 = phi_11530_;
    let _e360 = phi_11531_;
    if !(_e360) {
        discard;
    }
    global_10 = _e358;
    global_11 = _e356;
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
