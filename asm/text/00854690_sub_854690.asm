.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c3e048:byte
extern unk_c3e04c:byte
public sub_854690
.text segment byte public use32 'CODE'
sub_854690:
fld dword ptr ds:[unk_c3e048]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c3e04c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
