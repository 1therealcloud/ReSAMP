.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5fff90:near
public _sub_603490
.text segment byte public use32 'CODE'
_sub_603490:
xor eax, eax
mov byte ptr [ecx], 1
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
mov byte ptr [ecx + 0Ch], al
mov byte ptr [ecx + 0Dh], al
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], eax
call near ptr sub_5fff90
mov eax, ecx
ret
db 090h
.text ends
end
