.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e5a0:byte
public _sub_402DC5
.text segment byte public use32 'CODE'
_sub_402DC5:
push esi
call dword ptr ds:[unk_c9e5a0]
pop esi
ret
.text ends
end
