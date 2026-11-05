.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f068:byte
extern unk_b5f8a8:byte
public sub_84c210
.text segment byte public use32 'CODE'
sub_84c210:
fld dword ptr ds:[unk_85f068]
fmul dword ptr ds:[unk_85f068]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b5f8a8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
