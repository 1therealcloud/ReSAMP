.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc6c:byte
extern unk_b6ba58:byte
public sub_84cfe0
.text segment byte public use32 'CODE'
sub_84cfe0:
mov eax, dword ptr ds:[unk_8cbc6c]
mov dword ptr ds:[unk_b6ba58], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
