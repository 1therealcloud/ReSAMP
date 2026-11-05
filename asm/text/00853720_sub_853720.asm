.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87163c:byte
extern unk_c1c844:byte
public sub_853720
.text segment byte public use32 'CODE'
sub_853720:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_87163c]
fstp dword ptr ds:[unk_c1c844]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
