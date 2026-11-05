.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN21CAEVehicleAudioEntity9TerminateEv:near
extern _ZN8CVehicleD2Ev:near
extern _ZTV5CBoat:byte
extern _eh_handler_6f00f0:near
public _ZN5CBoatD2Ev
public loc_6f0136
public loc_6f0141
public loc_6f0152
.text segment byte public use32 'CODE'
_ZN5CBoatD2Ev:
push -1
push offset _eh_handler_6f00f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 0Ch], edi
mov dword ptr [edi], offset _ZTV5CBoat
mov ecx, dword ptr [edi + 057Ch]
test ecx, ecx
mov dword ptr [esp + 018h], 0
je short loc_6f0136
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [edi + 057Ch], 0
loc_6f0136:
lea esi, [edi + 0628h]
mov ebx, 2
loc_6f0141:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6f0152
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi], 0
loc_6f0152:
add esi, 4
dec ebx
jne short loc_6f0141
lea ecx, [edi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity9TerminateEv
mov ecx, edi
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN8CVehicleD2Ev
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
