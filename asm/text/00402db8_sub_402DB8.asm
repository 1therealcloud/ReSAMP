.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e609:byte
public _sub_402DB8
.text segment byte public use32 'CODE'
_sub_402DB8:
push ecx
push edx
push esi
call dword ptr ds:[unk_c9e609]
pop esi
pop edx
pop ecx
ret
.text ends
end
