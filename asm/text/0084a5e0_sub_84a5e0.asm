.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859c7c:byte
extern unk_a43594:byte
public sub_84a5e0
.text segment byte public use32 'CODE'
sub_84a5e0:
fld dword ptr ds:[unk_859c7c]
fmul dword ptr ds:[unk_859c7c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a43594]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
