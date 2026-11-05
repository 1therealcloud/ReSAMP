.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85c5bc:byte
extern unk_b4e6cc:byte
public sub_84bdb0
.text segment byte public use32 'CODE'
sub_84bdb0:
fld dword ptr ds:[unk_85c5bc]
fmul dword ptr ds:[unk_85c5bc]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b4e6cc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
