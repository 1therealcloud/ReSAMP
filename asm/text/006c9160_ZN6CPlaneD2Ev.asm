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
extern _ZTV6CPlane:byte
extern _ZdaPv:near
extern _eh_handler_6c9160:near
extern g_fxMan:byte
public _ZN6CPlaneD2Ev
public loc_6c91a1
public loc_6c91c7
public loc_6c91d3
public loc_6c91ec
public loc_6c91f8
public loc_6c9209
public loc_6c9229
.text segment byte public use32 'CODE'
_ZN6CPlaneD2Ev:
push -1
push offset _eh_handler_6c9160
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV6CPlane
mov eax, dword ptr [esi + 09D4h]
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_6c91ec
xor edi, edi
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
test eax, eax
jle short loc_6c91d3
loc_6c91a1:
mov eax, dword ptr [esi + 09D4h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_6c91c7
call near ptr _ZN10FxSystem_c4KillEv
mov ecx, dword ptr [esi + 09D4h]
mov edx, dword ptr [ecx + edi*4]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
loc_6c91c7:
mov ecx, esi
inc edi
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
cmp edi, eax
jl short loc_6c91a1
loc_6c91d3:
mov eax, dword ptr [esi + 09D4h]
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 09D4h], 0
loc_6c91ec:
push ebx
lea edi, [esi + 09E8h]
mov ebx, 4
loc_6c91f8:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_6c9209
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [edi], 0
loc_6c9209:
add edi, 4
dec ebx
jne short loc_6c91f8
mov ecx, dword ptr [esi + 09F8h]
test ecx, ecx
pop ebx
je short loc_6c9229
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 09F8h], 0
loc_6c9229:
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity9TerminateEv
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN11CAutomobileD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
