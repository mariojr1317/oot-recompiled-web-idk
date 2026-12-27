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

    let _e60 = global_7;
    let _e61 = global_8;
    let _e62 = global_10;
    switch i32(0u) {
        default: {
            let _e65 = dpdx(_e61);
            let _e66 = dpdy(_e61);
            let _e70 = global_3.member[_e62].member;
            if (_e60.z > 1f) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e75 = global_6.member_1;
            let _e76 = _e75.yy;
            let _e78 = global_6.member_2;
            let _e79 = vec2<f32>(_e78, 0f);
            let _e80 = (floor(_e60.xy) + _e79);
            let _e84 = fma(-(floor((_e80 / _e76))), _e76, _e80);
            let _e89 = (select(_e84, (_e84 - _e76), (_e84 > (_e76 - vec2<f32>(0.015625f, 0.015625f)))) - _e79);
            let _e98 = vec2<f32>(_e65.x, _e66.y);
            let _e107 = global_3.member[_e62].member_5;
            let _e111 = global_3.member[_e62].member_6;
            let _e115 = global_3.member[_e62].member_7;
            let _e119 = global_3.member[_e62].member_8;
            let _e120 = vec2<f32>(_e115, _e119);
            phi_672_ = fma(-((vec2<f32>((_e89.x + _e78), _e89.y) % _e76)), _e98, _e61);
            if any((_e120 != vec2<f32>(0f, 0f))) {
                let _e123 = vec2<f32>(_e107, _e111);
                phi_672_ = fma(floor((((_e61 + ((_e65 + _e66) * 0.5f)) - _e123) / (_e120 + select(vec2<f32>(0f, 0f), vec2<f32>(1f, 1f), (_e120 == vec2<f32>(0f, 0f)))))), _e120, _e123);
            }
            let _e135 = phi_672_;
            let _e139 = global_3.member[_e62].member_2;
            let _e143 = global_1.member[_e139].member_7;
            let _e147 = global_1.member[_e139].member_8;
            let _e151 = global_1.member[_e139].member_9;
            let _e155 = global_1.member[_e139].member_10;
            let _e156 = global_3.member[_e62].member_2;
            let _e160 = global_2.member[_e156].member;
            let _e164 = global_2.member[_e156].member_1;
            let _e168 = global_2.member[_e156].member_4;
            let _e172 = global_2.member[_e156].member_6;
            let _e174 = ((_e172 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e180 = ((select(_e135, fma(-(min(_e98, vec2<f32>(0f, 0f))), _e76, _e61), vec2(_e174)) * 1f) * vec2<f32>(_e143, _e147));
                    phi_3800_ = _e180;
                    if !(_e174) {
                        phi_3800_ = (round((_e180 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e186 = phi_3800_;
                    phi_3806_ = _e186;
                    if ((_e172 & 32u) != 0u) {
                        phi_3806_ = (_e186 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e191 = phi_3806_;
                    let _e195 = fma(_e191, _e164, ((vec2<f32>(_e151, _e155) * _e160) * vec2<f32>(-0.25f, -0.25f)));
                    phi_3833_ = _e195;
                    if _e174 {
                        phi_3833_ = (round((_e195 * 8f)) * vec2<f32>(0.125f, 0.125f));
                    }
                    let _e200 = phi_3833_;
                    let _e202 = ((_e172 & 16u) != 0u);
                    if _e202 {
                        let _e203 = _e168.xy;
                        let _e205 = (_e203 / _e164);
                        let _e208 = textureSampleGrad(global_4, global_5, (_e200 / _e203), (_e65 / _e205), (_e66 / _e205));
                        phi_6595_ = _e208;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e211 = phi_3923_;
                        let _e213 = phi_3925_;
                        let _e215 = phi_3927_;
                        local = _e213;
                        local_1 = _e211;
                        local_2 = _e213;
                        if (_e215 < select(1u, 2u, _e202)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e219 = vec2<i32>(floor(_e200));
                            let _e221 = vec2<i32>(_e168.xy);
                            let _e232 = textureLoad(global_4, vec3<i32>(clamp(_e219.x, 0i, (_e221.x - 1i)), clamp(_e219.y, 0i, (_e221.y - 1i)), 0i).xy, 0i);
                            let _e233 = vec4((_e215 == 0u));
                            phi_3923_ = select(_e232, _e211, _e233);
                            phi_3925_ = select(_e213, _e232, _e233);
                            phi_3927_ = (_e215 + 1u);
                        }
                    }
                    if !(_e202) {
                        let _e357 = local_2;
                        phi_6579_ = _e357;
                    } else {
                        let _e241 = local;
                        let _e243 = local_1;
                        phi_6579_ = mix(_e241, _e243, vec4(fract(f32())));
                    }
                    let _e246 = phi_6579_;
                    phi_6594_ = _e246;
                    if ((_e172 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e246.x, _e246.y, _e246.z, select(0f, 1f, ((i32((round((_e246.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e263 = phi_6594_;
                    phi_6595_ = _e263;
                    break;
                }
            }
            let _e265 = phi_6595_;
            let _e269 = global.member[_e70].member;
            let _e272 = fma(_e265.xyz, _e269.xyz, vec3<f32>(0f, 0f, 0f));
            let _e275 = fma(_e265.w, _e269.w, 0f);
            let _e278 = fma(2.0078433f, step(_e272.x, -0.50392157f), _e272.x);
            let _e284 = fma(2.0078433f, step(_e272.y, -0.50392157f), _e272.y);
            let _e290 = fma(2.0078433f, step(_e272.z, -0.50392157f), _e272.z);
            let _e295 = fma(2.0078433f, step(_e275, -0.50392157f), _e275);
            let _e298 = clamp(fma(-2.0078433f, step(1.5039216f, _e295), _e295), 0f, 1f);
            let _e303 = global.member[_e70].member_5[3i];
            if (_e298 < _e303) {
                phi_11534_ = vec4<f32>();
                phi_11535_ = false;
                break;
            }
            let _e305 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e278), _e278), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e284), _e284), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e290), _e290), 0f, 1f), _e298);
            let _e310 = vec4<f32>(_e305.x, _e305.y, _e305.z, _e298);
            let _e314 = global_3.member[_e62].member_4;
            phi_11533_ = _e310;
            if (_e314 > 0u) {
                let _e335 = (f32(((_e314 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11533_ = mix(_e310, vec4<f32>((f32(((_e314 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e314 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e314 >> u32(8u)) & 255u)) * 0.003921569f), _e335), vec4(_e335));
            }
            let _e340 = phi_11533_;
            phi_11534_ = _e340;
            phi_11535_ = true;
            break;
        }
    }
    let _e342 = phi_11534_;
    let _e344 = phi_11535_;
    if !(_e344) {
        discard;
    }
    global_11 = _e342;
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
