.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cc014:byte
extern unk_8cc018:byte
extern unk_b6baac:byte
public sub_84d290
.text segment byte public use32 'CODE'
sub_84d290:
fld dword ptr ds:[unk_8cc018]
fsub dword ptr ds:[unk_8cc014]
fstp dword ptr ds:[unk_b6baac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
