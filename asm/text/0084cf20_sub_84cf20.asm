.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc70:byte
extern unk_8cbc74:byte
extern unk_b6ba40:byte
public sub_84cf20
.text segment byte public use32 'CODE'
sub_84cf20:
fld dword ptr ds:[unk_8cbc74]
fsub dword ptr ds:[unk_8cbc70]
fstp dword ptr ds:[unk_b6ba40]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
