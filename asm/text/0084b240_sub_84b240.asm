.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a4d8:byte
extern unk_a9a800:byte
public sub_84b240
.text segment byte public use32 'CODE'
sub_84b240:
fld dword ptr ds:[unk_85a4d8]
fmul dword ptr ds:[unk_85a4d8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9a800]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
