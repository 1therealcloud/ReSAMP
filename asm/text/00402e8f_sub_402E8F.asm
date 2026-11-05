.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e43e:byte
public _sub_402E8F
.text segment byte public use32 'CODE'
_sub_402E8F:
push esi
push ebx
call dword ptr ds:[unk_c9e43e]
pop esi
ret
.text ends
end
