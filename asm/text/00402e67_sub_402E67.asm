.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e532:byte
public _sub_402E67
.text segment byte public use32 'CODE'
_sub_402E67:
push esi
push ebx
push ecx
push edx
push eax
mov eax, 040h
push eax
call dword ptr ds:[unk_c9e532]
pop edx
pop ecx
pop ebx
pop esi
ret
.text ends
end
