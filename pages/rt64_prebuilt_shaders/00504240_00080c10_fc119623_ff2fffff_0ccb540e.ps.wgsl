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
    var phi_3833_: vec2<f32>;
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

    let _e56 = global_6;
    let _e57 = global_7;
    let _e58 = global_9;
    switch i32(0u) {
        default: {
            let _e61 = dpdx(_e57);
            let _e62 = dpdy(_e57);
            let _e66 = global_3.member[_e58].member;
            if (_e56.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e71 = global_3.member[_e58].member_2;
            let _e75 = global_1.member[_e71].member_7;
            let _e79 = global_1.member[_e71].member_8;
            let _e83 = global_1.member[_e71].member_9;
            let _e87 = global_1.member[_e71].member_10;
            let _e88 = global_3.member[_e58].member_2;
            let _e92 = global_2.member[_e88].member;
            let _e96 = global_2.member[_e88].member_1;
            let _e100 = global_2.member[_e88].member_4;
            let _e104 = global_2.member[_e88].member_6;
            let _e106 = ((_e104 & 2u) != 0u);
            switch i32(0u) {
                default: {
                    let _e110 = ((_e57 * 1f) * vec2<f32>(_e75, _e79));
                    phi_3800_ = _e110;
                    if !(_e106) {
                        phi_3800_ = (round((_e110 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e116 = phi_3800_;
                    phi_3806_ = _e116;
                    if ((_e104 & 32u) != 0u) {
                        phi_3806_ = (_e116 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e121 = phi_3806_;
                    let _e125 = fma(_e121, _e96, ((vec2<f32>(_e83, _e87) * _e92) * vec2<f32>(-0.25f, -0.25f)));
                    phi_3833_ = _e125;
                    if _e106 {
                        phi_3833_ = (round((_e125 * 8f)) * vec2<f32>(0.125f, 0.125f));
                    }
                    let _e130 = phi_3833_;
                    let _e132 = ((_e104 & 16u) != 0u);
                    if _e132 {
                        let _e133 = _e100.xy;
                        let _e135 = (_e133 / _e96);
                        let _e138 = textureSampleGrad(global_4, global_5, (_e130 / _e133), (_e61 / _e135), (_e62 / _e135));
                        phi_6595_ = _e138;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e141 = phi_3923_;
                        let _e143 = phi_3925_;
                        let _e145 = phi_3927_;
                        local = _e143;
                        local_1 = _e141;
                        local_2 = _e143;
                        if (_e145 < select(1u, 2u, _e132)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e149 = vec2<i32>(floor(_e130));
                            let _e151 = vec2<i32>(_e100.xy);
                            let _e162 = textureLoad(global_4, vec3<i32>(clamp(_e149.x, 0i, (_e151.x - 1i)), clamp(_e149.y, 0i, (_e151.y - 1i)), 0i).xy, 0i);
                            let _e163 = vec4((_e145 == 0u));
                            phi_3923_ = select(_e162, _e141, _e163);
                            phi_3925_ = select(_e143, _e162, _e163);
                            phi_3927_ = (_e145 + 1u);
                        }
                    }
                    if !(_e132) {
                        let _e287 = local_2;
                        phi_6579_ = _e287;
                    } else {
                        let _e171 = local;
                        let _e173 = local_1;
                        phi_6579_ = mix(_e171, _e173, vec4(fract(f32())));
                    }
                    let _e176 = phi_6579_;
                    phi_6594_ = _e176;
                    if ((_e104 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e176.x, _e176.y, _e176.z, select(0f, 1f, ((i32((round((_e176.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e193 = phi_6594_;
                    phi_6595_ = _e193;
                    break;
                }
            }
            let _e195 = phi_6595_;
            let _e199 = global.member[_e66].member;
            let _e202 = fma(_e195.xyz, _e199.xyz, vec3<f32>(0f, 0f, 0f));
            let _e205 = fma(_e195.w, _e199.w, 0f);
            let _e208 = fma(2.0078433f, step(_e202.x, -0.50392157f), _e202.x);
            let _e214 = fma(2.0078433f, step(_e202.y, -0.50392157f), _e202.y);
            let _e220 = fma(2.0078433f, step(_e202.z, -0.50392157f), _e202.z);
            let _e225 = fma(2.0078433f, step(_e205, -0.50392157f), _e205);
            let _e228 = clamp(fma(-2.0078433f, step(1.5039216f, _e225), _e225), 0f, 1f);
            let _e229 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e208), _e208), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e214), _e214), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e220), _e220), 0f, 1f), _e228);
            let _e239 = vec4<f32>(_e229.x, _e229.y, _e229.z, 0.02745098f);
            let _e243 = global_3.member[_e58].member_4;
            phi_11528_ = _e239;
            if (_e243 > 0u) {
                let _e264 = (f32(((_e243 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e239, vec4<f32>((f32(((_e243 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e243 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e243 >> u32(8u)) & 255u)) * 0.003921569f), _e264), vec4(_e264));
            }
            let _e269 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e228);
            phi_11530_ = _e269;
            phi_11531_ = true;
            break;
        }
    }
    let _e271 = phi_11529_;
    let _e273 = phi_11530_;
    let _e275 = phi_11531_;
    if !(_e275) {
        discard;
    }
    global_10 = _e273;
    global_11 = _e271;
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
