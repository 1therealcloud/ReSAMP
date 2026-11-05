.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870650:byte
extern unk_c19640:byte
public sub_852af0
.text segment byte public use32 'CODE'
sub_852af0:
fld dword ptr ds:[unk_870650]
fmul dword ptr ds:[unk_870650]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c19640]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
