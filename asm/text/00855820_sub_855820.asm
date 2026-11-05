.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c88718:byte
extern unk_c8871c:byte
public sub_855820
.text segment byte public use32 'CODE'
sub_855820:
fld dword ptr ds:[unk_c88718]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c8871c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
