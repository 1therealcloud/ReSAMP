.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern _strcpy_0:near
extern _strlen:near
extern unk_8e36c0:byte
public __Getdays
public loc_82ed23
public loc_82ed56
public loc_82ed8d
.text segment byte public use32 'CODE'
__Getdays:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[unk_8e36c0]
xor esi, esi
xor ebx, ebx
loc_82ed23:
push dword ptr [edi + ebx*4 + 01Ch]
call near ptr _strlen
push dword ptr [edi + ebx*4]
mov ebp, eax
call near ptr _strlen
add eax, esi
inc ebx
cmp ebx, 7
pop ecx
pop ecx
lea esi, [eax + ebp*1 + 2]
jb short loc_82ed23
inc esi
push esi
call near ptr _malloc
mov ebp, eax
test ebp, ebp
pop ecx
je short loc_82ed8d
mov esi, ebp
xor ebx, ebx
loc_82ed56:
mov byte ptr [esi], 03Ah
push dword ptr [edi + ebx*4]
inc esi
push esi
call near ptr _strcpy_0
push eax
call near ptr _strlen
add esi, eax
mov byte ptr [esi], 03Ah
push dword ptr [edi + ebx*4 + 01Ch]
inc esi
push esi
call near ptr _strcpy_0
push eax
call near ptr _strlen
add esp, 018h
add esi, eax
inc ebx
cmp ebx, 7
jb short loc_82ed56
and byte ptr [esi], 0
loc_82ed8d:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret
.text ends
end
