.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV23CAEPedSpeechAudioEntity:byte
public _ZN23CAEPedSpeechAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov byte ptr [eax + 090h], cl
mov word ptr [eax + 092h], cx
mov byte ptr [eax + 098h], cl
mov byte ptr [eax + 099h], cl
mov byte ptr [eax + 09Ah], cl
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 0A0h], ecx
or ecx, 0FFFFFFFFh
mov dword ptr [eax], offset _ZTV23CAEPedSpeechAudioEntity
mov word ptr [eax + 0A4h], cx
mov word ptr [eax + 0A6h], cx
mov word ptr [eax + 0A8h], cx
mov dword ptr [eax + 0ACh], 0C2C80000h
mov word ptr [eax + 0B0h], cx
ret
db 090h
.text ends
end
