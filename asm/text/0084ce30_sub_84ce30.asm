.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbbf8:byte
extern unk_8cbbfc:byte
extern unk_b6ba20:byte
public sub_84ce30
.text segment byte public use32 'CODE'
sub_84ce30:
fld dword ptr ds:[unk_8cbbfc]
fsub dword ptr ds:[unk_8cbbf8]
fstp dword ptr ds:[unk_b6ba20]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
