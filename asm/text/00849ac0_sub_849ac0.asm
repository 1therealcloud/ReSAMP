.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8594fc:byte
extern unk_96a70c:byte
public sub_849ac0
.text segment byte public use32 'CODE'
sub_849ac0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8594fc]
fstp dword ptr ds:[unk_96a70c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
