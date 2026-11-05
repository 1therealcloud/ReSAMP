.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e726:byte
public _sub_402B23
.text segment byte public use32 'CODE'
_sub_402B23:
push ecx
push edx
push esi
push edi
push ebp
push eax
push ebx
call dword ptr ds:[unk_c9e726]
pop ebp
pop edi
pop esi
pop edx
pop ecx
ret
.text ends
end
