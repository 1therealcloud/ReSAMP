.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e541:byte
public _sub_402E7D
.text segment byte public use32 'CODE'
_sub_402E7D:
push edi
push esi
push ebx
push ecx
push edx
push eax
call dword ptr ds:[unk_c9e541]
pop edx
pop ecx
pop ebx
pop esi
pop edi
ret
.text ends
end
