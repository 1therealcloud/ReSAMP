.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4032C5:near
extern unk_c9e32b:byte
public _sub_402EEB
.text segment byte public use32 'CODE'
_sub_402EEB:
mov eax, dword ptr ds:[unk_c9e32b]
call near ptr _sub_4032C5
ret
.text ends
end
