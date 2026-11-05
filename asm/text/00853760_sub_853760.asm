.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87163c:byte
extern unk_c1c84c:byte
public sub_853760
.text segment byte public use32 'CODE'
sub_853760:
fld dword ptr ds:[unk_87163c]
fmul dword ptr ds:[unk_87163c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1c84c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
