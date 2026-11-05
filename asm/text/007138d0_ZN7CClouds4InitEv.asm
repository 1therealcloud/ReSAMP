.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern _ZN7CClouds13CloudRotationE:byte
extern _ZN7CClouds13MovingFogInitEv:near
extern _ZN7CClouds20VolumetricCloudsInitEv:near
extern _ZN7CClouds5ms_vcE:byte
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _texCloudmasked:byte
extern aCloud1:byte
extern aCloudhigh:byte
extern aCloudhighm:byte
extern aCloudmasked:byte
extern aLunar:byte
extern aParticle:byte
extern gpCloudTex:byte
extern gpMoonMask:byte
extern maskName:byte
public _ZN7CClouds4InitEv
.text segment byte public use32 'CODE'
_ZN7CClouds4InitEv:
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push 0
push offset aCloud1
call near ptr _Z13RwTextureReadPKcS0_
push 0
push offset aCloudmasked
mov dword ptr ds:[gpCloudTex], eax
call near ptr _Z13RwTextureReadPKcS0_
push offset maskName
push offset aLunar
mov dword ptr ds:[_texCloudmasked], eax
call near ptr _Z13RwTextureReadPKcS0_
push offset aCloudhighm
push offset aCloudhigh
mov dword ptr ds:[gpMoonMask], eax
call near ptr _Z13RwTextureReadPKcS0_
add esp, 028h
mov dword ptr ds:[_ZN7CClouds5ms_vcE], eax
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
mov dword ptr ds:[_ZN7CClouds13CloudRotationE], 0
call near ptr _ZN7CClouds20VolumetricCloudsInitEv
jmp near ptr _ZN7CClouds13MovingFogInitEv
db 090h,090h,090h,090h,090h
.text ends
end
