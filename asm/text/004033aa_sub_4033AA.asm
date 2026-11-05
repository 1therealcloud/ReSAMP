.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e86e:byte
public _sub_4033AA
.text segment byte public use32 'CODE'
_sub_4033AA:
push eax
call dword ptr ds:[unk_c9e86e]
ret
.text ends
end
