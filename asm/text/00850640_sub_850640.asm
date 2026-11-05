.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86b96c:byte
extern unk_c02ba0:byte
public sub_850640
.text segment byte public use32 'CODE'
sub_850640:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86b96c]
fstp dword ptr ds:[unk_c02ba0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
