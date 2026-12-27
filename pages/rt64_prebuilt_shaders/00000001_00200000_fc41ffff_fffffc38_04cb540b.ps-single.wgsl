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

struct type_30 {
    member: vec2<f32>,
    member_1: vec2<f32>,
    member_2: f32,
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
@group(3) @binding(0)
var<uniform> global_6: type_30;
var<private> global_7: vec4<f32>;
var<private> global_8: vec2<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: u32;
var<private> global_11: vec4<f32>;

fn function_() {
    var phi_672_: vec2<f32>;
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

    let _e61 = global_7;
    let _e62 = global_8;
    let _e63 = global_10;
    switch i32(0u) {
        default: {
            let _e66 = dpdx(_e62);
            let _e67 = dpdy(_e62);
            let _e71 = global_3.member[_e63].member;
            if (_e61.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e76 = global_6.member_1;
            let _e77 = _e76.yy;
            let _e79 = global_6.member_2;
            let _e80 = vec2<f32>(_e79, 0f);
            let _e81 = (floor(_e61.xy) + _e80);
            let _e85 = fma(-(floor((_e81 / _e77))), _e77, _e81);
            let _e90 = (select(_e85, (_e85 - _e77), (_e85 > (_e77 - vec2<f32>(0.015625f, 0.015625f)))) - _e80);
            let _e99 = vec2<f32>(_e66.x, _e67.y);
            let _e108 = global_3.member[_e63].member_5;
            let _e112 = global_3.member[_e63].member_6;
            let _e116 = global_3.member[_e63].member_7;
            let _e120 = global_3.member[_e63].member_8;
            let _e121 = vec2<f32>(_e116, _e120);
            phi_672_ = fma(-((vec2<f32>((_e90.x + _e79), _e90.y) % _e77)), _e99, _e62);
            if any((_e121 != vec2<f32>(0f, 0f))) {
                let _e124 = vec2<f32>(_e108, _e112);
                phi_672_ = fma(floor((((_e62 + ((_e66 + _e67) * 0.5f)) - _e124) / (_e121 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e121 == vec2<f32>(0f, 0f)))))), _e121, _e124);
            }
            let _e136 = phi_672_;
            let _e140 = global_3.member[_e63].member_2;
            let _e144 = global_1.member[_e140].member_7;
            let _e148 = global_1.member[_e140].member_8;
            let _e152 = global_1.member[_e140].member_9;
            let _e156 = global_1.member[_e140].member_10;
            let _e157 = global_3.member[_e63].member_2;
            let _e161 = global_2.member[_e157].member;
            let _e165 = global_2.member[_e157].member_1;
            let _e169 = global_2.member[_e157].member_4;
            let _e173 = global_2.member[_e157].member_6;
            let _e175 = ((_e173 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e181 = ((select(_e136, fma(-(min(_e99, vec2<f32>(0f, 0f))), _e77, _e62), vec2(_e175)) * 1f) * vec2<f32>(_e144, _e148));
                    phi_3800_ = _e181;
                    if !(_e175) {
                        phi_3800_ = (round((_e181 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e187 = phi_3800_;
                    phi_3806_ = _e187;
                    if ((_e173 & 32u) != 0u) {
                        phi_3806_ = (_e187 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e192 = phi_3806_;
                    let _e196 = fma(_e192, _e165, ((vec2<f32>(_e152, _e156) * _e161) * vec2<f32>(-0.25f, -0.25f)));
                    phi_3833_ = _e196;
                    if _e175 {
                        phi_3833_ = (round((_e196 * 8f)) * vec2<f32>(0.125f, 0.125f));
                    }
                    let _e201 = phi_3833_;
                    let _e203 = ((_e173 & 16u) != 0u);
                    if _e203 {
                        let _e205 = _e169.xy;
                        let _e207 = (_e205 / _e165);
                        let _e210 = textureSampleGrad(global_4, global_5, (_e201 / _e205), (_e66 / _e207), (_e67 / _e207));
                        phi_6595_ = _e210;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e212 = phi_3923_;
                        let _e214 = phi_3925_;
                        let _e216 = phi_3927_;
                        local = _e214;
                        local_1 = _e212;
                        local_2 = _e214;
                        if (_e216 < select(1u, 2u, _e203)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e220 = vec2<i32>(floor(_e201));
                            let _e222 = vec2<i32>(_e169.xy);
                            let _e233 = textureLoad(global_4, vec3<i32>(clamp(_e220.x, 0i, (_e222.x - 1i)), clamp(_e220.y, 0i, (_e222.y - 1i)), 0i).xy, 0i);
                            let _e234 = vec4((_e216 == 0u));
                            phi_3923_ = select(_e233, _e212, _e234);
                            phi_3925_ = select(_e214, _e233, _e234);
                            phi_3927_ = (_e216 + 1u);
                        }
                    }
                    if !(_e203) {
                        let _e350 = local_2;
                        phi_6579_ = _e350;
                    } else {
                        let _e242 = local;
                        let _e244 = local_1;
                        phi_6579_ = mix(_e242, _e244, vec4(fract(f32())));
                    }
                    let _e247 = phi_6579_;
                    phi_6594_ = _e247;
                    if ((_e173 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e247.x, _e247.y, _e247.z, select(0f, 1f, ((i32((round((_e247.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e264 = phi_6594_;
                    phi_6595_ = _e264;
                    break;
                }
            }
            let _e266 = phi_6595_;
            let _e270 = fma(2.0078433f, step(_e266.x, -0.50392157f), _e266.x);
            let _e276 = fma(2.0078433f, step(_e266.y, -0.50392157f), _e266.y);
            let _e282 = fma(2.0078433f, step(_e266.z, -0.50392157f), _e266.z);
            let _e287 = fma(2.0078433f, step(_e266.w, -0.50392157f), _e266.w);
            let _e288 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e270), _e270), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e276), _e276), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e282), _e282), 0f, 1f), _e287);
            let _e296 = global.member[_e71].member_5[3i];
            if (clamp(fma(-2.0078433f, step(1.5039216f, _e287), _e287), 0f, 1f) < _e296) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e303 = vec4<f32>(_e288.x, _e288.y, _e288.z, min(0.03137255f, 0.02745098f));
            let _e307 = global_3.member[_e63].member_4;
            phi_11533_ = _e303;
            if (_e307 > 0u) {
                let _e328 = (f32(((_e307 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e303, vec4<f32>((f32(((_e307 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e307 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e307 >> u32(8u)) & 255u)) * 0.003921569f), _e328), vec4(_e328));
            }
            let _e333 = phi_11533_;
            phi_11534_ = _e333;
            phi_11535_ = true;
            break;
        }
    }
    let _e335 = phi_11534_;
    let _e337 = phi_11535_;
    if !(_e337) {
        discard;
    }
    global_11 = _e335;
    return;
}

@fragment
fn PSMain(@builtin(position) param: vec4<f32>, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>, @location(2) @interpolate(flat) param_3: u32) -> @location(0) vec4<f32> {
    global_7 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e9 = global_11;
    return _e9;
}
