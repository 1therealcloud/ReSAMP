.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _memmove:near
extern _strlen:near
public __fptostr
public loc_832d0e
public loc_832d1a
public loc_832d1d
public loc_832d28
public loc_832d36
public loc_832d39
public loc_832d41
public loc_832d4b
public loc_832d5d
.text segment byte public use32 'CODE'
__fptostr:
push ebp
mov ebp, esp
mov edx, dword ptr [ebp + 010h]
mov ecx, dword ptr [edx + 0Ch]
push ebx
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
lea edi, [esi + 1]
mov byte ptr [esi], 030h
mov eax, edi
jle short loc_832d28
mov dword ptr [ebp + 8], ebx
xor ebx, ebx
loc_832d0e:
mov dl, byte ptr [ecx]
test dl, dl
je short loc_832d1a
movsx edx, dl
inc ecx
jmp short loc_832d1d
loc_832d1a:
push 030h
pop edx
loc_832d1d:
mov byte ptr [eax], dl
inc eax
dec dword ptr [ebp + 8]
jne short loc_832d0e
mov edx, dword ptr [ebp + 010h]
loc_832d28:
and byte ptr [eax], 0
test ebx, ebx
jl short loc_832d41
cmp byte ptr [ecx], 035h
jl short loc_832d41
jmp short loc_832d39
loc_832d36:
mov byte ptr [eax], 030h
loc_832d39:
dec eax
cmp byte ptr [eax], 039h
je short loc_832d36
inc byte ptr [eax]
loc_832d41:
cmp byte ptr [esi], 031h
jne short loc_832d4b
inc dword ptr [edx + 4]
jmp short loc_832d5d
loc_832d4b:
push edi
call near ptr _strlen
inc eax
push eax
push edi
push esi
call near ptr _memmove
add esp, 010h
loc_832d5d:
pop edi
pop esi
pop ebx
pop ebp
ret
.text ends
end
