.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStreamingInfo4InitEv
.text segment byte public use32 'CODE'
_ZN14CStreamingInfo4InitEv:
xor eax, eax
or edx, 0FFFFFFFFh
mov byte ptr [ecx + 010h], al
mov word ptr [ecx], dx
mov word ptr [ecx + 2], dx
mov word ptr [ecx + 4], dx
mov byte ptr [ecx + 7], al
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 8], eax
ret
db 090h,090h,090h
.text ends
end
