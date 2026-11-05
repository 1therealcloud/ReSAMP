.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity9TerminateEv:near
extern _ZN5CBikeD2Ev:near
extern _ZTV4CBmx:byte
extern _eh_handler_6bf9d0:near
public _ZN4CBmxD2Ev
.text segment byte public use32 'CODE'
_ZN4CBmxD2Ev:
push -1
push offset _eh_handler_6bf9d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV4CBmx
lea ecx, [esi + 0138h]
mov dword ptr [esp + 010h], 0
call near ptr _ZN21CAEVehicleAudioEntity9TerminateEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN5CBikeD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
