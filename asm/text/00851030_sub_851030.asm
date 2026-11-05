.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86c650:byte
extern unk_c0989c:byte
public sub_851030
.text segment byte public use32 'CODE'
sub_851030:
fld dword ptr ds:[unk_86c650]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c0989c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
