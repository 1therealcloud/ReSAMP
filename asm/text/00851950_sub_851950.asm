.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d218:byte
extern unk_c0fccc:byte
public sub_851950
.text segment byte public use32 'CODE'
sub_851950:
fld dword ptr ds:[unk_86d218]
fmul dword ptr ds:[unk_86d218]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0fccc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
