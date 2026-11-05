.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbf0c:byte
extern unk_b6ba00:byte
extern unk_b6ba7c:byte
public sub_84d0f0
.text segment byte public use32 'CODE'
sub_84d0f0:
fld dword ptr ds:[unk_8cbf0c]
fsub dword ptr ds:[unk_b6ba00]
fstp dword ptr ds:[unk_b6ba7c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
