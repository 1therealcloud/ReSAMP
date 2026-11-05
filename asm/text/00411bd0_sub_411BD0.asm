.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411BD0
.text segment byte public use32 'CODE'
_sub_411BD0:
mov eax, dword ptr [esp + 4]
add ecx, 020h
push esi
mov si, word ptr [ecx]
mov edx, eax
mov word ptr [edx], si
mov cl, byte ptr [ecx + 2]
mov byte ptr [edx + 2], cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
