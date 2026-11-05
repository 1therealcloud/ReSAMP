.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern _strcpy_0:near
extern _strlen:near
extern unk_8e36c0:byte
public __Getmonths
public loc_82edb0
public loc_82edec
public loc_82ee21
.text segment byte public use32 'CODE'
__Getmonths:
push ebp
mov ebp, esp
push ecx
push ecx
and dword ptr [ebp - 4], 0
push ebx
push esi
push edi
mov edi, dword ptr ds:[unk_8e36c0]
lea esi, [edi + 038h]
mov dword ptr [ebp - 8], 0Ch
loc_82edb0:
push dword ptr [esi + 030h]
call near ptr _strlen
push dword ptr [esi]
mov ebx, eax
call near ptr _strlen
add eax, dword ptr [ebp - 4]
pop ecx
lea eax, [eax + ebx*1 + 2]
add esi, 4
dec dword ptr [ebp - 8]
pop ecx
mov dword ptr [ebp - 4], eax
jne short loc_82edb0
inc eax
push eax
call near ptr _malloc
mov esi, eax
test esi, esi
pop ecx
mov dword ptr [ebp - 8], esi
je short loc_82ee21
push 0Ch
add edi, 068h
pop ebx
loc_82edec:
mov byte ptr [esi], 03Ah
push dword ptr [edi - 030h]
inc esi
push esi
call near ptr _strcpy_0
push eax
call near ptr _strlen
add esi, eax
mov byte ptr [esi], 03Ah
push dword ptr [edi]
inc esi
push esi
call near ptr _strcpy_0
push eax
call near ptr _strlen
add esp, 018h
add esi, eax
add edi, 4
dec ebx
jne short loc_82edec
and byte ptr [esi], 0
loc_82ee21:
mov eax, dword ptr [ebp - 8]
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
