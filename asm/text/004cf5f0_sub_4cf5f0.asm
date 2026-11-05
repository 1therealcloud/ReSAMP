.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern fZero:byte
extern sub_4cf2f0:near
extern sub_4cf510:near
extern sub_4d0c90:near
extern sub_4d0d40:near
extern sub_4d1190:near
public sub_4cf5f0
public loc_4cf628
public loc_4cf636
public loc_4cf63a
public loc_4cf642
public loc_4cf667
public loc_4cf678
public loc_4cf696
public loc_4cf6ac
public loc_4cf6ba
.text segment byte public use32 'CODE'
sub_4cf5f0:
push ecx
push ebx
push ebp
push esi
push edi
xor edi, edi
push edi
mov esi, ecx
call near ptr sub_4cf510
mov ebp, eax
mov eax, dword ptr [esi + 4]
mov cx, word ptr [eax + 4]
mov dl, cl
shr dl, 3
test dl, 1
je short loc_4cf636
shr cl, 2
test cl, 1
je short loc_4cf628
mov cl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr cl, 1
mov dword ptr [esp + 010h], eax
jmp short loc_4cf63a
loc_4cf628:
mov dl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr dl, 1
mov dword ptr [esp + 010h], eax
jmp short loc_4cf63a
loc_4cf636:
mov dword ptr [esp + 010h], edi
loc_4cf63a:
xor ebx, ebx
cmp word ptr [esi + 8], di
jle short loc_4cf667
loc_4cf642:
mov ecx, dword ptr [esi + 4]
push ebp
add ecx, edi
call near ptr sub_4d0d40
mov ecx, dword ptr [esi + 4]
push 0
add ecx, edi
call near ptr sub_4d0c90
add ebp, eax
movsx eax, word ptr [esi + 8]
inc ebx
add edi, 0Ch
cmp ebx, eax
jl short loc_4cf642
loc_4cf667:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_4cf678
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4cf678:
fld dword ptr [esi + 010h]
mov byte ptr [esi + 0Ah], 0
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4cf6ba
xor edi, edi
cmp word ptr [esi + 8], di
jle short loc_4cf6ac
xor ebx, ebx
loc_4cf696:
mov ecx, dword ptr [esi + 4]
add ecx, ebx
call near ptr sub_4d1190
movsx ecx, word ptr [esi + 8]
inc edi
add ebx, 0Ch
cmp edi, ecx
jl short loc_4cf696
loc_4cf6ac:
pop edi
mov ecx, esi
pop esi
pop ebp
pop ebx
add esp, 4
jmp near ptr sub_4cf2f0
loc_4cf6ba:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
.text ends
end
