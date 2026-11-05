.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c44:byte
extern unk_969004:byte
public sub_849640
.text segment byte public use32 'CODE'
sub_849640:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_858c44]
fstp dword ptr ds:[unk_969004]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
