.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858bf8:byte
public _sub_4115E0
.text segment byte public use32 'CODE'
_sub_4115E0:
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858bf8]
jmp near ptr __ftol2
db 090h
.text ends
end
