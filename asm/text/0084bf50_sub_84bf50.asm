.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85c6e4:byte
extern unk_b4ea1c:byte
public sub_84bf50
.text segment byte public use32 'CODE'
sub_84bf50:
fld dword ptr ds:[unk_85c6e4]
fmul dword ptr ds:[unk_85c6e4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b4ea1c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
