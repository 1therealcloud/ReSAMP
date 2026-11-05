.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CAEPedlessSpeechAudioEntity10InitialiseEv
.text segment byte public use32 'CODE'
_ZN27CAEPedlessSpeechAudioEntity10InitialiseEv:
mov edx, ecx
push ebx
xor ebx, ebx
push edi
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 0114h], ebx
mov dword ptr [edx + 0A0h], ebx
lea edi, [edx + 0B4h]
mov ecx, 013h
xor eax, eax
mov dword ptr [edx + 0ACh], 0C2C80000h
mov word ptr [edx + 0B0h], 0FFFFh
rep stosd
pop edi
mov byte ptr [edx + 098h], bl
mov byte ptr [edx + 099h], bl
mov byte ptr [edx + 09Ah], bl
mov byte ptr [edx + 09Bh], bl
mov byte ptr [edx + 09Ch], bl
mov word ptr [edx + 096h], bx
mov word ptr [edx + 092h], 4
mov byte ptr [edx + 090h], 1
pop ebx
ret
db 090h
.text ends
end
