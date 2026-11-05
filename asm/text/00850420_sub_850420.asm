.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86a464:byte
extern unk_bd012c:byte
public sub_850420
.text segment byte public use32 'CODE'
sub_850420:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86a464]
fstp dword ptr ds:[unk_bd012c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
