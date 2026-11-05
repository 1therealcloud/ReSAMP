.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_56DA10
.text segment byte public use32 'CODE'
_sub_56DA10:
mov eax, dword ptr [ecx + 0480h]
movzx ecx, byte ptr [esp + 4]
mov edx, dword ptr [eax + 034h]
shl ecx, 4
xor ecx, edx
and ecx, 010h
xor edx, ecx
mov dword ptr [eax + 034h], edx
ret 4
db 090h,090h
.text ends
end
