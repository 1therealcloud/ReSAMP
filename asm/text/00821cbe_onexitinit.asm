.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern unk_c9d428:byte
extern unk_c9d42c:byte
public ___onexitinit
public loc_821cd6
.text segment byte public use32 'CODE'
___onexitinit:
push 080h
call near ptr _malloc
test eax, eax
pop ecx
mov dword ptr ds:[unk_c9d42c], eax
jne short loc_821cd6
push 018h
pop eax
ret
loc_821cd6:
and dword ptr [eax], 0
mov eax, dword ptr ds:[unk_c9d42c]
mov dword ptr ds:[unk_c9d428], eax
xor eax, eax
ret
.text ends
end
