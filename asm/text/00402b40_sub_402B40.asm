.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e712:byte
public _sub_402B40
.text segment byte public use32 'CODE'
_sub_402B40:
pushad
push eax
push ebx
call dword ptr ds:[unk_c9e712]
popad
ret
.text ends
end
