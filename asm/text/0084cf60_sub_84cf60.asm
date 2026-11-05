.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc80:byte
extern unk_8cbc84:byte
extern unk_b6ba48:byte
public sub_84cf60
.text segment byte public use32 'CODE'
sub_84cf60:
fld dword ptr ds:[unk_8cbc84]
fsub dword ptr ds:[unk_8cbc80]
fstp dword ptr ds:[unk_b6ba48]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
