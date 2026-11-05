.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6d0ca0
.text segment byte public use32 'CODE'
sub_6d0ca0:
lea eax, [ecx + 0574h]
mov cl, byte ptr [esp + 4]
mov dl, cl
mov dh, dl
mov ecx, edx
shl ecx, 010h
mov cx, dx
mov dword ptr [eax], ecx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
