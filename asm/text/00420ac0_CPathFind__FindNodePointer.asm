.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPathFind__FindNodePointer
.text segment byte public use32 'CODE'
CPathFind__FindNodePointer:
mov eax, dword ptr [esp + 4]
movzx edx, word ptr [esp + 4]
shr eax, 010h
imul eax, eax, 01Ch
add eax, dword ptr [ecx + edx*4 + 0804h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
