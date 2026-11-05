.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e1a50
.text segment byte public use32 'CODE'
sub_7e1a50:
mov ecx, dword ptr [esp + 4]
movzx ax, byte ptr [ecx]
movzx cx, byte ptr [ecx + 1]
shl eax, 8
add eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
