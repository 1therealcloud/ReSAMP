.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern InitUnknownRenderingSubsystem:near
extern TheCamera:byte
extern _Z13LoadingScreenPKcS0_S0_:near
extern _ZN11CFileLoader9LoadLevelEPKc:near
extern _ZN11CTheScripts15StartTestScriptEv:near
extern _ZN11CTheScripts7ProcessEv:near
extern _ZN5CGame5Init1EPKc:near
extern _ZN5CGame5Init2EPKc:near
extern _ZN5CGame5Init3EPKc:near
extern _ZN7CCamera7ProcessEv:near
extern _ZN9CColAccel10startCacheEv:near
extern _ZN9CColAccel8endCacheEv:near
extern aDataDefault_dat:byte
extern aLoadingTheGame:byte
extern aStartScript:byte
public _ZN5CGame10InitialiseEPKc
.text segment byte public use32 'CODE'
_ZN5CGame10InitialiseEPKc:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN5CGame5Init1EPKc
call near ptr _ZN9CColAccel10startCacheEv
push offset aDataDefault_dat
call near ptr _ZN11CFileLoader9LoadLevelEPKc
push esi
call near ptr _ZN11CFileLoader9LoadLevelEPKc
call near ptr _ZN9CColAccel8endCacheEv
push esi
call near ptr _ZN5CGame5Init2EPKc
call near ptr InitUnknownRenderingSubsystem
push 0
push offset aStartScript
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 01Ch
call near ptr _ZN11CTheScripts15StartTestScriptEv
call near ptr _ZN11CTheScripts7ProcessEv
mov ecx, offset TheCamera
call near ptr _ZN7CCamera7ProcessEv
push esi
call near ptr _ZN5CGame5Init3EPKc
add esp, 4
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
