.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859c18:byte
extern unk_a430a4:byte
public sub_84a4e0
.text segment byte public use32 'CODE'
sub_84a4e0:
fld dword ptr ds:[unk_859c18]
fmul dword ptr ds:[unk_859c18]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a430a4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
