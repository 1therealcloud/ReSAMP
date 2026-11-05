.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86c854:byte
extern unk_c0afc4:byte
public sub_851360
.text segment byte public use32 'CODE'
sub_851360:
fld dword ptr ds:[unk_86c854]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c0afc4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
