.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b5f87c:byte
public sub_4d63e0
public loc_4d63f2
.text segment byte public use32 'CODE'
sub_4d63e0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
cmp ecx, dword ptr [eax + 014h]
jne short loc_4d63f2
mov dword ptr ds:[unk_b5f87c], eax
loc_4d63f2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
