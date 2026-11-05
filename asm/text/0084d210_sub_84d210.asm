.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbfd0:byte
extern unk_8cbfd4:byte
extern unk_b6ba9c:byte
public sub_84d210
.text segment byte public use32 'CODE'
sub_84d210:
fld dword ptr ds:[unk_8cbfd4]
fsub dword ptr ds:[unk_8cbfd0]
fstp dword ptr ds:[unk_b6ba9c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
