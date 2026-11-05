.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc94:byte
extern unk_8cbc98:byte
extern unk_b6ba5c:byte
public sub_84cff0
.text segment byte public use32 'CODE'
sub_84cff0:
fld dword ptr ds:[unk_8cbc98]
fsub dword ptr ds:[unk_8cbc94]
fstp dword ptr ds:[unk_b6ba5c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
