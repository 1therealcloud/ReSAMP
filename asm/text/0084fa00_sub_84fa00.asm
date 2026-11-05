.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866e58:byte
extern unk_bb4228:byte
public sub_84fa00
.text segment byte public use32 'CODE'
sub_84fa00:
fld dword ptr ds:[unk_866e58]
fmul dword ptr ds:[unk_866e58]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb4228]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
