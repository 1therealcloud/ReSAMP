.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f098:byte
extern unk_b612b4:byte
public sub_84c3d0
.text segment byte public use32 'CODE'
sub_84c3d0:
fld dword ptr ds:[unk_85f098]
fmul dword ptr ds:[unk_85f098]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b612b4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
