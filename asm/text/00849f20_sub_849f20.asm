.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859a68:byte
extern unk_96ea88:byte
public sub_849f20
.text segment byte public use32 'CODE'
sub_849f20:
fld dword ptr ds:[unk_859a68]
fmul dword ptr ds:[unk_859a68]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96ea88]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
