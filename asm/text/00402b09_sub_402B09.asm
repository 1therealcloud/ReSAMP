.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e6ed:byte
public _sub_402B09
.text segment byte public use32 'CODE'
_sub_402B09:
push ecx
push edx
push esi
push edi
push ebp
push ebx
push 0
push ebp
push eax
push 0
push 0
call dword ptr ds:[unk_c9e6ed]
pop ebp
pop edi
pop esi
pop edx
pop ecx
ret
.text ends
end
