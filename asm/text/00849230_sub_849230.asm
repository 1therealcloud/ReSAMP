.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b9c:byte
extern unk_96556c:byte
public sub_849230
.text segment byte public use32 'CODE'
sub_849230:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_858b9c]
fstp dword ptr ds:[unk_96556c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
