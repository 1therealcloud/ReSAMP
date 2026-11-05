.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c34:byte
extern unk_9689f0:byte
public sub_8493f0
.text segment byte public use32 'CODE'
sub_8493f0:
fld dword ptr ds:[unk_858c34]
fmul dword ptr ds:[unk_858c34]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_9689f0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
