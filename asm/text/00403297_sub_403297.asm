.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e480:byte
public _sub_403297
.text segment byte public use32 'CODE'
_sub_403297:
xor eax, eax
mov ax, dx
push eax
call dword ptr ds:[unk_c9e480]
ret
.text ends
end
