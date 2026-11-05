.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86f0ec:byte
extern unk_c18c24:byte
public sub_8522c0
.text segment byte public use32 'CODE'
sub_8522c0:
fld dword ptr ds:[unk_86f0ec]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18c24]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
