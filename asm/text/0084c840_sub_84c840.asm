.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae658:byte
extern unk_8ae65c:byte
extern unk_b613bc:byte
public sub_84c840
.text segment byte public use32 'CODE'
sub_84c840:
fld dword ptr ds:[unk_8ae65c]
fsub dword ptr ds:[unk_8ae658]
fstp dword ptr ds:[unk_b613bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
