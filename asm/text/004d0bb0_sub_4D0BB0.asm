.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_85c6d8:byte
public _sub_4D0BB0
.text segment byte public use32 'CODE'
_sub_4D0BB0:
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_85c6d8]
jmp near ptr __ftol2
db 090h
.text ends
end
