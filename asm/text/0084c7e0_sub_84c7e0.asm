.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae608:byte
extern unk_8ae60c:byte
extern unk_b613b0:byte
public sub_84c7e0
.text segment byte public use32 'CODE'
sub_84c7e0:
fld dword ptr ds:[unk_8ae60c]
fsub dword ptr ds:[unk_8ae608]
fstp dword ptr ds:[unk_b613b0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
