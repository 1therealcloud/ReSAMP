.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d47c:byte
extern unk_c17094:byte
public sub_851d50
.text segment byte public use32 'CODE'
sub_851d50:
fld dword ptr ds:[unk_86d47c]
fmul dword ptr ds:[unk_86d47c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c17094]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
