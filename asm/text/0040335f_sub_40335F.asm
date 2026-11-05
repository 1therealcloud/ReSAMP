.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e6c4:byte
public _sub_40335F
.text segment byte public use32 'CODE'
_sub_40335F:
push ebx
mov eax, 0Ah
push eax
mov eax, 0
push eax
mov eax, 0
push eax
call dword ptr ds:[unk_c9e6c4]
ret
.text ends
end
