.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86f10c:byte
extern unk_c18c84:byte
public sub_852380
.text segment byte public use32 'CODE'
sub_852380:
fld dword ptr ds:[unk_86f10c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18c84]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
