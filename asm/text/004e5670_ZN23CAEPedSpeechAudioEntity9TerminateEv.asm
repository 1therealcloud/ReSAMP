.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4e3fb0:near
public _ZN23CAEPedSpeechAudioEntity9TerminateEv
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity9TerminateEv:
push esi
mov esi, ecx
call near ptr sub_4e3fb0
xor eax, eax
or ecx, 0FFFFFFFFh
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 090h], al
mov word ptr [esi + 092h], cx
mov word ptr [esi + 094h], cx
mov byte ptr [esi + 098h], al
mov byte ptr [esi + 099h], al
mov byte ptr [esi + 09Ah], al
mov dword ptr [esi + 0A0h], eax
mov word ptr [esi + 0A4h], cx
mov word ptr [esi + 0A6h], cx
mov word ptr [esi + 0A8h], cx
mov dword ptr [esi + 0ACh], 0C2C80000h
pop esi
ret
db 090h,090h,090h
.text ends
end
