.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d80:byte
extern unk_bb3dd8:byte
public sub_84f7c0
.text segment byte public use32 'CODE'
sub_84f7c0:
fld dword ptr ds:[unk_866d80]
fmul dword ptr ds:[unk_866d80]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb3dd8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
