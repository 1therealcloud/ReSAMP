.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN21CAEVehicleAudioEntity9TerminateEv:near
extern _ZN8CVehicleD2Ev:near
extern _ZTV11CAutomobile:byte
extern _eh_handler_6a61e0:near
public _ZN11CAutomobileD2Ev
public loc_6a621f
public loc_6a6234
public loc_6a6249
.text segment byte public use32 'CODE'
_ZN11CAutomobileD2Ev:
push -1
push offset _eh_handler_6a61e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV11CAutomobile
mov ecx, dword ptr [esi + 057Ch]
xor edi, edi
cmp ecx, edi
mov dword ptr [esp + 014h], edi
je short loc_6a621f
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 057Ch], edi
loc_6a621f:
mov ecx, dword ptr [esi + 0978h]
cmp ecx, edi
je short loc_6a6234
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 0978h], edi
loc_6a6234:
mov ecx, dword ptr [esi + 097Ch]
cmp ecx, edi
je short loc_6a6249
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 097Ch], edi
loc_6a6249:
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity9TerminateEv
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN8CVehicleD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
