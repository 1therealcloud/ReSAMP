.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind15UpdateStreamingEb:near
public sub_450d70
.text segment byte public use32 'CODE'
sub_450d70:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 03C70h], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 03C74h], edx
mov edx, dword ptr [esp + 010h]
push 1
mov byte ptr [ecx + 03C6Ch], 1
mov dword ptr [ecx + 03C78h], eax
mov dword ptr [ecx + 03C7Ch], edx
call near ptr _ZN9CPathFind15UpdateStreamingEb
ret 010h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
