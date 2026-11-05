.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e6fc:byte
public _sub_402B36
.text segment byte public use32 'CODE'
_sub_402B36:
pushad
push eax
call dword ptr ds:[unk_c9e6fc]
popad
ret
.text ends
end
