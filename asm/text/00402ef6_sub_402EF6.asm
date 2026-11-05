.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e559:byte
public _sub_402EF6
.text segment byte public use32 'CODE'
_sub_402EF6:
push esi
call dword ptr ds:[unk_c9e559]
pop esi
ret
.text ends
end
