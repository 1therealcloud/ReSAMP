.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc60:byte
extern unk_8cbc64:byte
extern unk_b6ba30:byte
public sub_84ceb0
.text segment byte public use32 'CODE'
sub_84ceb0:
fld dword ptr ds:[unk_8cbc64]
fsub dword ptr ds:[unk_8cbc60]
fstp dword ptr ds:[unk_b6ba30]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
