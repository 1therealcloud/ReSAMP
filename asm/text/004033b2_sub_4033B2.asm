.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e4f9:byte
public _sub_4033B2
.text segment byte public use32 'CODE'
_sub_4033B2:
push eax
call dword ptr ds:[unk_c9e4f9]
mov ebx, eax
pop eax
ret
.text ends
end
