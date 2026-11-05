.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13LoadingScreenPKcS0_S0_:near
extern _ZN15ProcObjectMan_c4InitEv:near
extern _ZN17InteriorManager_c4InitEv:near
extern _ZN22CRealTimeShadowManager4InitEv:near
extern _ZN22WaterCreatureManager_c4InitEv:near
extern _ZN4CPad5ClearEbb:near
extern _ZN4CPad6GetPadEi:near
extern aLoadScene:byte
extern aLoadingTheGame:byte
extern aProceduralInte:byte
extern dummy_730AC0:near
extern g_interiorMan:byte
extern g_procObjMan:byte
extern g_realTimeShadowMan:byte
extern g_waterCreatureMan:byte
public _ZN5CGame5Init3EPKc
.text segment byte public use32 'CODE'
_ZN5CGame5Init3EPKc:
push 0
push offset aLoadScene
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 0Ch
push 1
push 1
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
push 1
push 1
push 1
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
push 1
call near ptr dummy_730AC0
push 0
push offset aProceduralInte
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 010h
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c4InitEv
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_c4InitEv
mov ecx, offset g_waterCreatureMan
call near ptr _ZN22WaterCreatureManager_c4InitEv
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManager4InitEv
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
