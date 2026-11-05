.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c85c:byte
extern unk_c0afd0:byte
public sub_8513c0
.text segment byte public use32 'CODE'
sub_8513c0:
fld dword ptr ds:[unk_86c85c]
fmul dword ptr ds:[unk_86c85c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0afd0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
