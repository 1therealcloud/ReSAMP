.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc00:byte
extern unk_b6b9cc:byte
extern unk_b6ba24:byte
public sub_84ce50
.text segment byte public use32 'CODE'
sub_84ce50:
fld dword ptr ds:[unk_b6b9cc]
fsub dword ptr ds:[unk_8cbc00]
fstp dword ptr ds:[unk_b6ba24]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
