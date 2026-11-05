.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96ea98:byte
extern unk_96eab8:byte
extern unk_977b7c:byte
public sub_44df30
.text segment byte public use32 'CODE'
sub_44df30:
mov eax, dword ptr ds:[unk_96eab8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax*4 + unk_96ea98], ecx
mov dword ptr [eax*4 + unk_977b7c], edx
inc eax
mov dword ptr ds:[unk_96eab8], eax
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
