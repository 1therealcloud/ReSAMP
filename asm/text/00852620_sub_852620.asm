.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f644:byte
extern unk_c18cd8:byte
public sub_852620
.text segment byte public use32 'CODE'
sub_852620:
fld dword ptr ds:[unk_86f644]
fmul dword ptr ds:[unk_86f644]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18cd8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
