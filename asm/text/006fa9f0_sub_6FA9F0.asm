.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b1c:byte
extern unk_b7c4dc:byte
public _sub_6FA9F0
.text segment byte public use32 'CODE'
_sub_6FA9F0:
fld dword ptr ds:[unk_b7c4dc]
fmul dword ptr ds:[unk_858b1c]
ret
db 090h,090h,090h
.text ends
end
