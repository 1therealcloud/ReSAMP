.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c11SetWindDataEP5RwV3dPf:near
extern _ZN11FxManager_c13LoadFxProjectEPc:near
extern _ZN11FxManager_c4InitEv:near
extern _ZN4Fx_c17InitStaticSystemsEv:near
extern _ZN8CWeather4WindE:byte
extern _ZN8CWeather7WindDirE:byte
extern aModelsEffects_:byte
extern g_fxMan:byte
public _ZN4Fx_c4InitEv
.text segment byte public use32 'CODE'
_ZN4Fx_c4InitEv:
push esi
mov esi, ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c4InitEv
push offset aModelsEffects_
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c13LoadFxProjectEPc
push offset _ZN8CWeather4WindE
push offset _ZN8CWeather7WindDirE
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c11SetWindDataEP5RwV3dPf
mov ecx, esi
call near ptr _ZN4Fx_c17InitStaticSystemsEv
mov dword ptr [esi + 050h], 0
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
