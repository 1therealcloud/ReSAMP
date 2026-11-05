.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorU:byte
extern sub_7899a1:near
public sub_7908b1
public loc_7908bb
public loc_7908d6
public loc_7908d9
public loc_7908dd
public loc_7908e1
public loc_7908f5
public loc_7908fe
public loc_79090e
public loc_790928
.text segment byte public use32 'CODE'
sub_7908b1:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
jmp short loc_7908d9
loc_7908bb:
mov eax, dword ptr [esi + 4]
dec eax
je short loc_79090e
sub eax, 4
je short loc_7908d6
dec eax
dec eax
je short loc_7908fe
dec eax
je short loc_7908f5
dec eax
dec eax
jne short loc_7908e1
mov esi, dword ptr [esi + 020h]
jmp short loc_7908d9
loc_7908d6:
mov esi, dword ptr [esi + 018h]
loc_7908d9:
test esi, esi
jne short loc_7908bb
loc_7908dd:
xor eax, eax
jmp short loc_790928
loc_7908e1:
push offset aInternalErrorU
push 0
push 0
push edi
call near ptr sub_7899a1
add esp, 010h
jmp short loc_7908dd
loc_7908f5:
mov eax, dword ptr [esi + 01Ch]
imul eax, dword ptr [esi + 018h]
jmp short loc_790928
loc_7908fe:
push dword ptr [esi + 010h]
mov ecx, edi
call near ptr sub_7908b1
imul eax, dword ptr [esi + 014h]
jmp short loc_790928
loc_79090e:
push ebx
push dword ptr [esi + 0Ch]
mov ecx, edi
call near ptr sub_7908b1
push dword ptr [esi + 8]
mov ecx, edi
mov ebx, eax
call near ptr sub_7908b1
add eax, ebx
pop ebx
loc_790928:
pop edi
pop esi
ret 4
.text ends
end
