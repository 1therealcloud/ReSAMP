.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc78:byte
extern unk_8cbc7c:byte
extern unk_b6ba44:byte
public sub_84cf40
.text segment byte public use32 'CODE'
sub_84cf40:
fld dword ptr ds:[unk_8cbc7c]
fsub dword ptr ds:[unk_8cbc78]
fstp dword ptr ds:[unk_b6ba44]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
