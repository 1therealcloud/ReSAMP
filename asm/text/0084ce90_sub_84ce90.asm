.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc14:byte
extern unk_b6b9d0:byte
extern unk_b6ba2c:byte
public sub_84ce90
.text segment byte public use32 'CODE'
sub_84ce90:
fld dword ptr ds:[unk_b6b9d0]
fsub dword ptr ds:[unk_8cbc14]
fstp dword ptr ds:[unk_b6ba2c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
