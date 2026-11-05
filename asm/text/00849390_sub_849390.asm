.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858c2c:byte
extern unk_9689e4:byte
public sub_849390
.text segment byte public use32 'CODE'
sub_849390:
fld dword ptr ds:[unk_858c2c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_9689e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
