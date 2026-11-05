.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e26d8:byte
extern unk_8e26dc:byte
public sub_80a810
.text segment byte public use32 'CODE'
sub_80a810:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[unk_8e26d8], eax
mov dword ptr ds:[unk_8e26dc], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
