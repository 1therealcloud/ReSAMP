.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86387c:byte
extern unk_b717e0:byte
public sub_84da50
.text segment byte public use32 'CODE'
sub_84da50:
fld dword ptr ds:[unk_86387c]
fmul dword ptr ds:[unk_86387c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b717e0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
