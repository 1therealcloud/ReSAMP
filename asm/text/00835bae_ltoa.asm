.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _xtoa:near
public __ltoa
public loc_835bbf
.text segment byte public use32 'CODE'
__ltoa:
push ebp
mov ebp, esp
xor eax, eax
cmp dword ptr [ebp + 010h], 0Ah
jne short loc_835bbf
cmp dword ptr [ebp + 8], eax
jge short loc_835bbf
inc eax
loc_835bbf:
mov ecx, dword ptr [ebp + 0Ch]
push eax
push dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 8]
call near ptr _xtoa
mov eax, dword ptr [ebp + 0Ch]
pop ecx
pop ecx
pop ebp
ret
.text ends
end
