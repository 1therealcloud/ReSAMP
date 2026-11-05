.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858c00:byte
extern unk_9655e8:byte
public sub_8492d0
.text segment byte public use32 'CODE'
sub_8492d0:
fld dword ptr ds:[unk_858c00]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_9655e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
