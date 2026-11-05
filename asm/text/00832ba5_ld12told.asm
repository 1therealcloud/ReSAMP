.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RoundMan:near
public __ld12told
public loc_832bf8
public loc_832bfb
public loc_832c09
.text segment byte public use32 'CODE'
__ld12told:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 8]
and dword ptr [ebp - 4], 0
xor ecx, ecx
mov cx, word ptr [eax + 0Ah]
push esi
push edi
push 040h
mov esi, ecx
and ecx, 08000h
mov edi, ecx
mov ecx, dword ptr [eax + 6]
mov dword ptr [ebp - 010h], ecx
mov ecx, dword ptr [eax + 2]
movzx eax, word ptr [eax]
shl eax, 010h
mov dword ptr [ebp - 8], eax
lea eax, [ebp - 010h]
push eax
and esi, 07FFFh
mov dword ptr [ebp - 0Ch], ecx
call near ptr __RoundMan
test eax, eax
pop ecx
pop ecx
je short loc_832bf8
mov ecx, 080000000h
inc esi
jmp short loc_832bfb
loc_832bf8:
mov ecx, dword ptr [ebp - 010h]
loc_832bfb:
cmp si, 07FFFh
jne short loc_832c09
mov dword ptr [ebp - 4], 1
loc_832c09:
mov eax, dword ptr [ebp + 0Ch]
or edi, esi
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [ebp - 0Ch]
mov word ptr [eax + 8], di
pop edi
mov dword ptr [eax], ecx
mov eax, dword ptr [ebp - 4]
pop esi
leave
ret
.text ends
end
