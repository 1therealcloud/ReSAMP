.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae67c:byte
extern unk_8ae680:byte
extern unk_b613c4:byte
public sub_84c880
.text segment byte public use32 'CODE'
sub_84c880:
fld dword ptr ds:[unk_8ae680]
fsub dword ptr ds:[unk_8ae67c]
fstp dword ptr ds:[unk_b613c4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
