.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73424:byte
extern unk_b73428:byte
public _sub_45AF90
.text segment byte public use32 'CODE'
_sub_45AF90:
mov ecx, dword ptr ds:[unk_b73424]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_b73428]
mov dword ptr [eax + 4], edx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
