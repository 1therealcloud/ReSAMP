.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_862e50:byte
extern unk_b6bc84:byte
public sub_84d570
.text segment byte public use32 'CODE'
sub_84d570:
fld dword ptr ds:[unk_862e50]
fmul dword ptr ds:[unk_862e50]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b6bc84]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
