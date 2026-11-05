.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbf44:byte
extern unk_8cbf48:byte
extern unk_b6ba88:byte
public sub_84d150
.text segment byte public use32 'CODE'
sub_84d150:
fld dword ptr ds:[unk_8cbf48]
fsub dword ptr ds:[unk_8cbf44]
fstp dword ptr ds:[unk_b6ba88]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
