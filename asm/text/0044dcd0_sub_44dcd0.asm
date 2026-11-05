.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96f030:byte
extern unk_977b70:byte
extern unk_977b74:byte
extern unk_977b78:byte
public sub_44dcd0
.text segment byte public use32 'CODE'
sub_44dcd0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_977b70], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_977b74], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_977b78], eax
mov byte ptr ds:[unk_96f030], 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
