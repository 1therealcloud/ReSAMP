.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870c18:byte
extern unk_c196d4:byte
public sub_852e70
.text segment byte public use32 'CODE'
sub_852e70:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870c18]
fstp dword ptr ds:[unk_c196d4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
