.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11CAutomobileD2Ev:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN21CAEVehicleAudioEntity9TerminateEv:near
extern _ZN8CVehicle15GetPlaneNumGunsEv:near
extern _ZTV5CHeli:byte
extern _ZdaPv:near
extern _eh_handler_6c4340:near
extern g_fxMan:byte
public _ZN5CHeliD2Ev
public loc_6c4381
public loc_6c43a7
public loc_6c43b3
public loc_6c43cd
.text segment byte public use32 'CODE'
_ZN5CHeliD2Ev:
push -1
push offset _eh_handler_6c4340
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV5CHeli
mov eax, dword ptr [esi + 0A0Ch]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6c43cd
push edi
xor edi, edi
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
test eax, eax
jle short loc_6c43b3
loc_6c4381:
mov eax, dword ptr [esi + 0A0Ch]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_6c43a7
call near ptr _ZN10FxSystem_c4KillEv
mov ecx, dword ptr [esi + 0A0Ch]
mov edx, dword ptr [ecx + edi*4]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
loc_6c43a7:
mov ecx, esi
inc edi
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
cmp edi, eax
jl short loc_6c4381
loc_6c43b3:
mov eax, dword ptr [esi + 0A0Ch]
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 0A0Ch], 0
pop edi
loc_6c43cd:
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity9TerminateEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CAutomobileD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
