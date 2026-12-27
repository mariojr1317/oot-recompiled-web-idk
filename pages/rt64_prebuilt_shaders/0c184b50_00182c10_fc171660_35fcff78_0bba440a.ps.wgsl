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
                            let _e149 = (vec2<i32>(1i, 1i) * _e148);
                            let _e152 = (((_e146 % _e149) + _e149) % _e149);
                            let _e154 = (_e149 - vec2<i32>(1i, 1i));
                            let _e159 = (_e148.x - 1i);
                            let _e162 = (_e146 + vec2<i32>(0i, 1i));
                            let _e165 = (((_e162 % _e149) + _e149) % _e149);
                            let _e172 = (_e146 + vec2<i32>(1i, 0i));
                            let _e175 = (((_e172 % _e149) + _e149) % _e149);
                            let _e182 = (_e146 + vec2<i32>(1i, 1i));
                            let _e185 = (((_e182 % _e149) + _e149) % _e149);
                            let _e194 = textureLoad(global_4, vec3<i32>(clamp(_e146.x, 0i, _e159), select((_e154 - _e152), _e152, (_e152 < _e148)).y, 0i).xy, 0i);
                            let _e197 = textureLoad(global_4, vec3<i32>(clamp(_e162.x, 0i, _e159), select((_e154 - _e165), _e165, (_e165 < _e148)).y, 0i).xy, 0i);
                            let _e200 = textureLoad(global_4, vec3<i32>(clamp(_e172.x, 0i, _e159), select((_e154 - _e175), _e175, (_e175 < _e148)).y, 0i).xy, 0i);
                            let _e203 = textureLoad(global_4, vec3<i32>(clamp(_e182.x, 0i, _e159), select((_e154 - _e185), _e185, (_e185 < _e148)).y, 0i).xy, 0i);
                            let _e205 = (_e127 - vec2<f32>(_e146));
                            let _e223 = mix((mix(_e194, _e200, vec4(_e205.x)) + ((_e197 - _e194) * _e205.y)), (mix(_e203, _e197, vec4((1f - _e205.x))) + ((_e200 - _e203) * (1f - _e205.y))), vec4(step(1f, (_e205.x + _e205.y))));
                            let _e224 = vec4((_e142 == 0u));
                            phi_3923_ = select(_e223, _e138, _e224);
                            phi_3925_ = select(_e140, _e223, _e224);
                            phi_3927_ = (_e142 + 1u);
                        }
                    }
                    if !(_e129) {
                        let _e383 = local_2;
                        phi_6579_ = _e383;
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
            let _e269 = global.member[_e68].member_1[0i];
            let _e270 = _e256.xyz;
            let _e271 = _e260.xyz;
            let _e274 = fma((_e270 - _e271), vec3(_e269), _e270);
            let _e277 = fma(_e256.w, _e260.w, 0f);
            let _e279 = fma(2.0078433f, step(_e277, -0.50392157f), _e277);
            let _e281 = fma(-2.0078433f, step(1.5039216f, _e279), _e279);
            let _e284 = fma(2.0078433f, step(_e274.x, -1.0039216f), _e274.x);
            let _e289 = fma(2.0078433f, step(_e274.y, -1.0039216f), _e274.y);
            let _e294 = fma(2.0078433f, step(_e274.z, -1.0039216f), _e274.z);
            let _e298 = _e264.xyz;
            let _e301 = fma((_e271 - _e298), vec4<f32>(fma(-2.0078433f, step(1.0039216f, _e284), _e284), fma(-2.0078433f, step(1.0039216f, _e289), _e289), fma(-2.0078433f, step(1.0039216f, _e294), _e294), _e281).xyz, _e298);
            let _e302 = fma(0f, 0f, _e281);
            let _e305 = fma(2.0078433f, step(_e301.x, -0.50392157f), _e301.x);
            let _e311 = fma(2.0078433f, step(_e301.y, -0.50392157f), _e301.y);
            let _e317 = fma(2.0078433f, step(_e301.z, -0.50392157f), _e301.z);
            let _e322 = fma(2.0078433f, step(_e302, -0.50392157f), _e302);
            let _e325 = clamp(fma(-2.0078433f, step(1.5039216f, _e322), _e322), 0f, 1f);
            let _e326 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e305), _e305), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e311), _e311), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e317), _e317), 0f, 1f), _e325);
            let _e336 = vec4<f32>(_e326.x, _e326.y, _e326.z, 0f);
            let _e340 = global_3.member[_e60].member_4;
            phi_11528_ = _e336;
            if (_e340 > 0u) {
                let _e361 = (f32(((_e340 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e336, vec4<f32>((f32(((_e340 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e340 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e340 >> u32(8u)) & 255u)) * 0.003921569f), _e361), vec4(_e361));
            }
            let _e366 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e325);
            phi_11530_ = _e366;
            phi_11531_ = true;
            break;
        }
    }
    let _e368 = phi_11529_;
    let _e370 = phi_11530_;
    let _e372 = phi_11531_;
    if !(_e372) {
        discard;
    }
    global_10 = _e370;
    global_11 = _e368;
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
