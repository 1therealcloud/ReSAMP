.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab30:byte
public sub_80e970
.text segment byte public use32 'CODE'
sub_80e970:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
mov eax, 1
mov dword ptr ds:[unk_c9ab30], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
