.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f0f4:byte
extern unk_c18c30:byte
public sub_852320
.text segment byte public use32 'CODE'
sub_852320:
fld dword ptr ds:[unk_86f0f4]
fmul dword ptr ds:[unk_86f0f4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18c30]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
