.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d20c:byte
extern unk_c0e988:byte
public sub_851890
.text segment byte public use32 'CODE'
sub_851890:
fld dword ptr ds:[unk_86d20c]
fmul dword ptr ds:[unk_86d20c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0e988]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
