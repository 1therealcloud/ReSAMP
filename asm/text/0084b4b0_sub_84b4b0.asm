.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a5b4:byte
extern unk_a9ada4:byte
public sub_84b4b0
.text segment byte public use32 'CODE'
sub_84b4b0:
fld dword ptr ds:[unk_85a5b4]
fmul dword ptr ds:[unk_85a5b4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9ada4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
