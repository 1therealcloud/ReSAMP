.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity9TerminateEv:near
extern _ZN8CVehicleD2Ev:near
extern _ZTV6CTrain:byte
extern _eh_handler_6f54d0:near
public _ZN6CTrainD2Ev
.text segment byte public use32 'CODE'
_ZN6CTrainD2Ev:
push -1
push offset _eh_handler_6f54d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV6CTrain
lea ecx, [esi + 0138h]
mov dword ptr [esp + 010h], 0
call near ptr _ZN21CAEVehicleAudioEntity9TerminateEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN8CVehicleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
