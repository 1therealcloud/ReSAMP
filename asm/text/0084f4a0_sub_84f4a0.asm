.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d20:byte
extern unk_baf61c:byte
public sub_84f4a0
.text segment byte public use32 'CODE'
sub_84f4a0:
fld dword ptr ds:[unk_866d20]
fmul dword ptr ds:[unk_866d20]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_baf61c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
