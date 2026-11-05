.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c08:byte
extern unk_9655f4:byte
public sub_849330
.text segment byte public use32 'CODE'
sub_849330:
fld dword ptr ds:[unk_858c08]
fmul dword ptr ds:[unk_858c08]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_9655f4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
