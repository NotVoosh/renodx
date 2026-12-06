#include "../../common.hlsli"

Texture2D<float4> t4 : register(t4);
Texture2D<float4> t3 : register(t3);
Texture2D<float4> t2 : register(t2);
Texture2D<float4> t1 : register(t1);
Texture2D<float4> t0 : register(t0);
SamplerState s1_s : register(s1);
SamplerState s0_s : register(s0);
cbuffer cb0 : register(b0){
  float4 cb0[149];
}

void main(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = -cb0[131].xyxy * float4(0.5,0.5,0.5,0.5) + cb0[28].xyxy;
  r1.xy = min(v1.xy, r0.zw);
  r1.xyzw = t0.SampleBias(s0_s, r1.xy, cb0[4].x).xyzw;
  r2.xyzw = v1.xyxy * float4(2,2,2,2) + float4(-1,-1,-1,-1);
  r1.y = dot(r2.zw, r2.zw);
  r2.xyzw = r2.xyzw * r1.yyyy;
  r2.xyzw = cb0[143].xxxx * r2.xyzw * CUSTOM_CHROMATIC_ABERRATION;
  r2.xyzw = r2.xyzw * float4(-0.333333343,-0.333333343,-0.666666687,-0.666666687) + v1.xyxy;
  r0.xyzw = min(r2.xyzw, r0.xyzw);
  r2.xyzw = t0.SampleBias(s0_s, r0.xy, cb0[4].x).xyzw;
  r0.xyzw = t0.SampleBias(s0_s, r0.zw, cb0[4].x).xyzw;
  r0.x = r1.x;
  r0.y = r2.y;
  r1.xyz = fastSrgbDecodeSafe(r0.xyz);
  r2.xy = -cb0[135].xy * float2(0.5,0.5) + cb0[28].xy;
  r2.xy = min(v1.xy, r2.xy);
  r2.xy = r2.xy * cb0[148].zw + float2(0.5,0.5);
  r2.zw = floor(r2.xy);
  r2.xy = frac(r2.xy);
  r3.xyzw = -r2.xyxy * float4(0.5,0.5,0.166666672,0.166666672) + float4(0.5,0.5,0.5,0.5);
  r3.xyzw = r2.xyxy * r3.xyzw + float4(0.5,0.5,-0.5,-0.5);
  r4.xy = r2.xy * float2(0.5,0.5) + float2(-1,-1);
  r4.zw = r2.xy * r2.xy;
  r4.xy = r4.zw * r4.xy + float2(0.666666687,0.666666687);
  r3.xyzw = r2.xyxy * r3.xyzw + float4(0.166666672,0.166666672,0.166666672,0.166666672);
  r2.xy = float2(1,1) + -r4.xy;
  r2.xy = r2.xy + -r3.xy;
  r2.xy = r2.xy + -r3.zw;
  r3.zw = r3.zw + r4.xy;
  r3.xy = r3.xy + r2.xy;
  r4.zw = float2(1,1) / r3.zw;
  r4.zw = r4.xy * r4.zw + float2(-1,-1);
  r5.xy = float2(1,1) / r3.xy;
  r4.xy = r2.xy * r5.xy + float2(1,1);
  r5.xyzw = r4.zwxw + r2.zwzw;
  r5.xyzw = float4(-0.5,-0.5,-0.5,-0.5) + r5.xyzw;
  r5.xyzw = cb0[148].xyxy * r5.xyzw;
  r5.xyzw = min(float4(1,1,1,1), r5.xyzw);
  r6.xyzw = t1.SampleLevel(s0_s, r5.xy, 0).xyzw;
  r5.xyzw = t1.SampleLevel(s0_s, r5.zw, 0).xyzw;
  r5.xyz = r5.xyz * r3.xxx;
  r5.xyz = r3.zzz * r6.xyz + r5.xyz;
  r2.xyzw = r4.zyxy + r2.zwzw;
  r2.xyzw = float4(-0.5,-0.5,-0.5,-0.5) + r2.xyzw;
  r2.xyzw = cb0[148].xyxy * r2.xyzw;
  r2.xyzw = min(float4(1,1,1,1), r2.xyzw);
  r4.xyzw = t1.SampleLevel(s0_s, r2.xy, 0).xyzw;
  r2.xyzw = t1.SampleLevel(s0_s, r2.zw, 0).xyzw;
  r2.xyz = r3.xxx * r2.xyz;
  r2.xyz = r3.zzz * r4.xyz + r2.xyz;
  r2.xyz = r3.yyy * r2.xyz;
  r2.xyz = r3.www * r5.xyz + r2.xyz;
  r2.xyz = r2.xyz * r2.xyz;
  r2.xyz = cb0[138].xxx * r2.xyz * CUSTOM_BLOOM;
  r2.xyz = cb0[138].yzw * r2.xyz;
  r0.xyz = r1.xyz + r2.xyz;
  if (cb0[145].z > 0) {
    r1.xy = -cb0[145].xy + v1.xy;
    r1.yz = cb0[145].zz * abs(r1.xy) * min(1.f, CUSTOM_VIGNETTE);
    r1.x = cb0[144].w * r1.y;
    r0.w = dot(r1.xz, r1.xz);
    r0.w = 1 + -r0.w;
    r0.w = max(0, r0.w);
    r0.w = log2(r0.w);
    r0.w = cb0[145].w * r0.w * max(1.f, CUSTOM_VIGNETTE);
    r0.w = exp2(r0.w);
    r1.xyz = float3(1,1,1) + -cb0[144].xyz;
    r1.xyz = r0.www * r1.xyz + cb0[144].xyz;
    r1.xyz = r1.xyz * r0.xyz;
  } else {
    r1.xyz = r0.xyz;
  }
  r1.xyz = cb0[136].www * r1.xyz;
  if (cb0[137].w > 0) {
    r2.xyz = fastSrgbEncodeSafe(r1.xyz);
    r3.xyz = handleUserLUT(r1.xyz, t4, s0_s, cb0[137].xyz, 1);
    r3.xyz = r3.xyz + -r2.xyz;
    r2.xyz = cb0[137].www * r3.xyz + r2.xyz;
    r1.xyz = fastSrgbDecodeSafe(r2.xyz);
  }
  r1.xyz = lutShaper(r1.xyz, false, 1);
  if(CUSTOM_LUT_SAMPLE == 0.f){
  r0.w = cb0[136].z * r1.z;
  r0.w = floor(r0.w);
  r1.xy = cb0[136].zz * r1.xy;
  r2.xy = float2(0.5,0.5) * cb0[136].xy;
  r2.yz = r1.xy * cb0[136].xy + r2.xy;
  r2.x = r0.w * cb0[136].y + r2.y;
  r3.xyzw = t3.SampleLevel(s0_s, r2.xz, 0).xyzw;
  r1.x = cb0[136].y;
  r1.y = 0;
  r1.xy = r2.xz + r1.xy;
  r2.xyzw = t3.SampleLevel(s0_s, r1.xy, 0).xyzw;
  r0.w = r1.z * cb0[136].z + -r0.w;
  r1.xyz = r2.xyz + -r3.xyz;
  r1.xyz = r0.www * r1.xyz + r3.xyz;
  } else {
    r1.xyz = renodx::lut::SampleTetrahedral(t3, r1.xyz, cb0[136].z + 1u);
  }
  if (CUSTOM_FILM_GRAIN_TYPE == 0.f) {
  r2.xy = v1.xy * cb0[147].xy + cb0[147].zw;
  r2.xyzw = t2.SampleBias(s1_s, r2.xy, cb0[4].x).xyzw;
  r0.w = -0.5 + r2.w;
  r0.w = r0.w + r0.w;
  r2.x = renodx::color::y::from::BT709(saturate(r1.xyz));
  r2.x = sqrt(r2.x);
  r2.x = cb0[146].y * -r2.x + 1;
  r2.yzw = r1.xyz * r0.www;
  r2.yzw = cb0[146].xxx * r2.yzw * CUSTOM_FILM_GRAIN;
  r1.xyz = r2.yzw * r2.xxx + r1.xyz;
  } else {
    r1.xyz = applyFilmGrain(r1.xyz, v1);
  }
  r1.xyz = fastSrgbEncodeSafe(r1.xyz);
  r0.xyz = renodx::color::srgb::EncodeSafe(r0.xyz);
  r1.w = saturate(r1.w);
  r1.xyz = r1.xyz + -r0.xyz;
  r1.xyz = r1.www * r1.xyz + r0.xyz;
  r1.xyz = renodx::color::srgb::DecodeSafe(r1.xyz);
  if (CUSTOM_COUNT_OLD_2 == CUSTOM_COUNT_NEW_2) {
    r1.xyz = GradeAndDisplayMap(r1.xyz);
  }
  if(CUSTOM_COUNT_OLD == CUSTOM_COUNT_NEW){
    r1.xyz = PostToneMapScale(r1.xyz, true);
  } else {
    r1.xyz = renodx::color::srgb::EncodeSafe(r1.xyz);
  }
  o0.xyzw = r1.xyzw;
  return;
}