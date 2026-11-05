.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbf20:byte
extern unk_8cbf24:byte
extern unk_b6ba80:byte
public sub_84d110
.text segment byte public use32 'CODE'
sub_84d110:
fld dword ptr ds:[unk_8cbf20]
fsub dword ptr ds:[unk_8cbf24]
fstp dword ptr ds:[unk_b6ba80]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
