.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85c668:byte
extern unk_b4e760:byte
public sub_84be70
.text segment byte public use32 'CODE'
sub_84be70:
fld dword ptr ds:[unk_85c668]
fmul dword ptr ds:[unk_85c668]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b4e760]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
