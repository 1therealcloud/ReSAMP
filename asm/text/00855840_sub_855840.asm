.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872b14:byte
extern unk_c88720:byte
public sub_855840
.text segment byte public use32 'CODE'
sub_855840:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872b14]
fstp dword ptr ds:[unk_c88720]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
