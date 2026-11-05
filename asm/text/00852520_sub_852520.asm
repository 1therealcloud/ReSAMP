.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f43c:byte
extern unk_c18cb8:byte
public sub_852520
.text segment byte public use32 'CODE'
sub_852520:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86f43c]
fstp dword ptr ds:[unk_c18cb8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
