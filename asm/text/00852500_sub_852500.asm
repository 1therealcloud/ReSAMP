.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86f434:byte
extern unk_c18cb4:byte
public sub_852500
.text segment byte public use32 'CODE'
sub_852500:
fld dword ptr ds:[unk_86f434]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18cb4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
