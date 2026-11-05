.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV15CAEAudioChannel:byte
public _ZN15CAEAudioChannelC2Etjt
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannelC2Etjt:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
push esi
mov si, word ptr [esp + 014h]
mov word ptr [eax + 055h], si
movzx esi, si
mov dword ptr [eax + 4], ecx
mov cx, word ptr [esp + 0Ch]
mov word ptr [eax + 03Ah], cx
mov ecx, dword ptr [esp + 010h]
shr esi, 3
imul esi, ecx
xor edx, edx
mov dword ptr [eax + 04Fh], esi
mov dword ptr [eax], offset _ZTV15CAEAudioChannel
mov dword ptr [eax + 028h], edx
mov dword ptr [eax + 05Ch], edx
mov dword ptr [eax + 03Ch], ecx
mov word ptr [eax + 057h], dx
mov word ptr [eax + 053h], 2
mov word ptr [eax + 049h], 1
mov dword ptr [eax + 04Bh], ecx
mov dword ptr [eax + 040h], ecx
mov word ptr [eax + 047h], 1
mov dword ptr [eax + 034h], 0C2C80000h
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], edx
mov byte ptr [eax + 038h], dl
mov byte ptr [eax + 044h], dl
mov byte ptr [eax + 045h], dl
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
