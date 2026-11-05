.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870648:byte
extern unk_c19634:byte
public sub_852a90
.text segment byte public use32 'CODE'
sub_852a90:
fld dword ptr ds:[unk_870648]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c19634]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
