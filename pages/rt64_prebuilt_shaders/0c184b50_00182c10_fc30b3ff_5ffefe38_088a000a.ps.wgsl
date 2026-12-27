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

    let _e57 = global_6;
    let _e58 = global_7;
    let _e59 = global_9;
    switch i32(0u) {
        default: {
            let _e62 = dpdx(_e58);
            let _e63 = dpdy(_e58);
            let _e67 = global_3.member[_e59].member;
            if (_e57.z > 0.9980469f) {
                phi_11529_ = vec4<f32>();
                phi_11530_ = vec4<f32>();
                phi_11531_ = false;
                break;
            }
            let _e72 = global_3.member[_e59].member_2;
            let _e76 = global_1.member[_e72].member_7;
            let _e80 = global_1.member[_e72].member_8;
            let _e84 = global_1.member[_e72].member_9;
            let _e88 = global_1.member[_e72].member_10;
            let _e89 = global_3.member[_e59].member_2;
            let _e93 = global_2.member[_e89].member;
            let _e97 = global_2.member[_e89].member_1;
            let _e101 = global_2.member[_e89].member_4;
            let _e105 = global_2.member[_e89].member_6;
            switch i32(0u) {
                default: {
                    let _e111 = ((_e58 * 1f) * vec2<f32>(_e76, _e80));
                    phi_3800_ = _e111;
                    if !(((_e105 & 2u) != 0u)) {
                        phi_3800_ = (round((_e111 * 128f)) * vec2<f32>(0.0078125f, 0.0078125f));
                    }
                    let _e117 = phi_3800_;
                    phi_3806_ = _e117;
                    if ((_e105 & 32u) != 0u) {
                        phi_3806_ = (_e117 + vec2<f32>(0.5f, 0.5f));
                    }
                    let _e122 = phi_3806_;
                    let _e126 = fma(_e122, _e97, ((vec2<f32>(_e84, _e88) * _e93) * vec2<f32>(-0.25f, -0.25f)));
                    let _e128 = ((_e105 & 16u) != 0u);
                    if _e128 {
                        let _e129 = _e101.xy;
                        let _e131 = (_e129 / _e97);
                        let _e134 = textureSampleGrad(global_4, global_5, (_e126 / _e129), (_e62 / _e131), (_e63 / _e131));
                        phi_6595_ = _e134;
                        break;
                    }
                    phi_3923_ = vec4<f32>();
                    phi_3925_ = vec4<f32>();
                    phi_3927_ = 0u;
                    loop {
                        let _e137 = phi_3923_;
                        let _e139 = phi_3925_;
                        let _e141 = phi_3927_;
                        local = _e139;
                        local_1 = _e137;
                        local_2 = _e139;
                        if (_e141 < select(1u, 2u, _e128)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e145 = vec2<i32>(floor(_e126));
                            let _e147 = vec2<i32>(_e101.xy);
                            let _e148 = (vec2<i32>(1i, 1i) * _e147);
                            let _e151 = (((_e145 % _e148) + _e148) % _e148);
                            let _e153 = (_e148 - vec2<i32>(1i, 1i));
                            let _e155 = select((_e153 - _e151), _e151, (_e151 < _e147));
                            let _e159 = ((((_e145 + vec2<i32>(0i, 1i)) % _e148) + _e148) % _e148);
                            let _e162 = select((_e153 - _e159), _e159, (_e159 < _e147));
                            let _e166 = ((((_e145 + vec2<i32>(1i, 0i)) % _e148) + _e148) % _e148);
                            let _e169 = select((_e153 - _e166), _e166, (_e166 < _e147));
                            let _e173 = ((((_e145 + vec2<i32>(1i, 1i)) % _e148) + _e148) % _e148);
                            let _e176 = select((_e153 - _e173), _e173, (_e173 < _e147));
                            let _e181 = textureLoad(global_4, vec3<i32>(_e155.x, _e155.y, 0i).xy, 0i);
                            let _e186 = textureLoad(global_4, vec3<i32>(_e162.x, _e162.y, 0i).xy, 0i);
                            let _e191 = textureLoad(global_4, vec3<i32>(_e169.x, _e169.y, 0i).xy, 0i);
                            let _e196 = textureLoad(global_4, vec3<i32>(_e176.x, _e176.y, 0i).xy, 0i);
                            let _e198 = (_e126 - vec2<f32>(_e145));
                            let _e216 = mix((mix(_e181, _e191, vec4(_e198.x)) + ((_e186 - _e181) * _e198.y)), (mix(_e196, _e186, vec4((1f - _e198.x))) + ((_e191 - _e196) * (1f - _e198.y))), vec4(step(1f, (_e198.x + _e198.y))));
                            let _e217 = vec4((_e141 == 0u));
                            phi_3923_ = select(_e216, _e137, _e217);
                            phi_3925_ = select(_e139, _e216, _e217);
                            phi_3927_ = (_e141 + 1u);
                        }
                    }
                    if !(_e128) {
                        let _e369 = local_2;
                        phi_6579_ = _e369;
                    } else {
                        let _e225 = local;
                        let _e227 = local_1;
                        phi_6579_ = mix(_e225, _e227, vec4(fract(f32())));
                    }
                    let _e230 = phi_6579_;
                    phi_6594_ = _e230;
                    if ((_e105 & 1u) != 0u) {
                        phi_6594_ = vec4<f32>(_e230.x, _e230.y, _e230.z, select(0f, 1f, ((i32((round((_e230.w * 255f)) % 8f)) & 4i) != 0i)));
                    }
                    let _e247 = phi_6594_;
                    phi_6595_ = _e247;
                    break;
                }
            }
            let _e249 = phi_6595_;
            let _e253 = global.member[_e67].member;
            let _e257 = global.member[_e67].member_3;
            let _e259 = _e257.xyz;
            let _e262 = fma((_e253.xyz - _e259), _e249.xyz, _e259);
            let _e265 = fma(_e253.w, _e249.w, 0f);
            let _e267 = fma(2.0078433f, step(_e265, -0.50392157f), _e265);
            let _e269 = fma(-2.0078433f, step(1.5039216f, _e267), _e267);
            let _e272 = fma(2.0078433f, step(_e262.x, -0.50392157f), _e262.x);
            let _e277 = fma(2.0078433f, step(_e262.y, -0.50392157f), _e262.y);
            let _e282 = fma(2.0078433f, step(_e262.z, -0.50392157f), _e262.z);
            let _e287 = fma(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec4<f32>(fma(-2.0078433f, step(1.5039216f, _e272), _e272), fma(-2.0078433f, step(1.5039216f, _e277), _e277), fma(-2.0078433f, step(1.5039216f, _e282), _e282), _e269).xyz);
            let _e288 = fma(0f, 0f, _e269);
            let _e291 = fma(2.0078433f, step(_e287.x, -0.50392157f), _e287.x);
            let _e297 = fma(2.0078433f, step(_e287.y, -0.50392157f), _e287.y);
            let _e303 = fma(2.0078433f, step(_e287.z, -0.50392157f), _e287.z);
            let _e308 = fma(2.0078433f, step(_e288, -0.50392157f), _e288);
            let _e311 = clamp(fma(-2.0078433f, step(1.5039216f, _e308), _e308), 0f, 1f);
            let _e312 = vec4<f32>(clamp(fma(-2.0078433f, step(1.5039216f, _e291), _e291), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e297), _e297), 0f, 1f), clamp(fma(-2.0078433f, step(1.5039216f, _e303), _e303), 0f, 1f), _e311);
            let _e322 = vec4<f32>(_e312.x, _e312.y, _e312.z, 0f);
            let _e326 = global_3.member[_e59].member_4;
            phi_11528_ = _e322;
            if (_e326 > 0u) {
                let _e347 = (f32(((_e326 >> u32(0u)) & 255u)) * 0.003921569f);
                phi_11528_ = mix(_e322, vec4<f32>((f32(((_e326 >> u32(24u)) & 255u)) * 0.003921569f), (f32(((_e326 >> u32(16u)) & 255u)) * 0.003921569f), (f32(((_e326 >> u32(8u)) & 255u)) * 0.003921569f), _e347), vec4(_e347));
            }
            let _e352 = phi_11528_;
            phi_11529_ = vec4<f32>(vec4<f32>(1f, 1f, 1f, 1f).x, vec4<f32>(1f, 1f, 1f, 1f).y, vec4<f32>(1f, 1f, 1f, 1f).z, _e311);
            phi_11530_ = _e352;
            phi_11531_ = true;
            break;
        }
    }
    let _e354 = phi_11529_;
    let _e356 = phi_11530_;
    let _e358 = phi_11531_;
    if !(_e358) {
        discard;
    }
    global_10 = _e356;
    global_11 = _e354;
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
