.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e1cd:byte
extern unk_c9e69c:byte
public _sub_403379
.text segment byte public use32 'CODE'
_sub_403379:
push eax
push ecx
push edx
mov ebx, eax
lea eax, ds:[unk_c9e1cd]
push eax
mov eax, 1
push eax
push ebx
call dword ptr ds:[unk_c9e69c]
pop edx
pop ecx
pop eax
ret
.text ends
end
