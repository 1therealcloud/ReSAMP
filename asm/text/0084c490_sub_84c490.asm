.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f0b8:byte
extern unk_b612cc:byte
public sub_84c490
.text segment byte public use32 'CODE'
sub_84c490:
fld dword ptr ds:[unk_85f0b8]
fmul dword ptr ds:[unk_85f0b8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b612cc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
