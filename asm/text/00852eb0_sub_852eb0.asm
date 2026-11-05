.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870c18:byte
extern unk_c196dc:byte
public sub_852eb0
.text segment byte public use32 'CODE'
sub_852eb0:
fld dword ptr ds:[unk_870c18]
fmul dword ptr ds:[unk_870c18]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c196dc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
