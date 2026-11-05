.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _xtoa:near
public __itoa
public loc_835b9a
public loc_835b9f
.text segment byte public use32 'CODE'
__itoa:
push ebp
mov ebp, esp
cmp dword ptr [ebp + 010h], 0Ah
mov eax, dword ptr [ebp + 8]
jne short loc_835b9a
test eax, eax
jge short loc_835b9a
push 1
push 0Ah
jmp short loc_835b9f
loc_835b9a:
push 0
push dword ptr [ebp + 010h]
loc_835b9f:
mov ecx, dword ptr [ebp + 0Ch]
call near ptr _xtoa
mov eax, dword ptr [ebp + 0Ch]
pop ecx
pop ecx
pop ebp
ret
.text ends
end
