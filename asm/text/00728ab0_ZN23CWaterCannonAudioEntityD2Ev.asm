.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CAEWaterCannonAudioEntity9TerminateEv:near
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _ZTV25CAEWaterCannonAudioEntity:byte
extern _eh_handler_728ab0:near
public _ZN23CWaterCannonAudioEntityD2Ev
.text segment byte public use32 'CODE'
_ZN23CWaterCannonAudioEntityD2Ev:
push -1
push offset _eh_handler_728ab0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV25CAEWaterCannonAudioEntity
mov dword ptr [esp + 010h], 0
call near ptr _ZN25CAEWaterCannonAudioEntity9TerminateEv
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
