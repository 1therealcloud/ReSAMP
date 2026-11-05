.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41B910
.text segment byte public use32 'CODE'
_sub_41B910:
movzx eax, word ptr [esp + 4]
shr eax, 0Ah
push esi
mov esi, dword ptr [ecx + eax*4 + 0804h]
xor edx, edx
test esi, esi
setne dl
mov al, dl
pop esi
ret 4
db 090h,090h,090h
.text ends
end
