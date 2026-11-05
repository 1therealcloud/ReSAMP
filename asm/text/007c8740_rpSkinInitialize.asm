.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _BonesUsedSort:near
extern _qsort:near
extern unk_c978a8:byte
public __rpSkinInitialize
public loc_7c876e
public loc_7c8776
public loc_7c879a
public loc_7c87bd
public loc_7c87dd
public loc_7c87e1
public loc_7c87f4
public loc_7c880f
.text segment byte public use32 'CODE'
__rpSkinInitialize:
mov eax, dword ptr ds:[unk_c978a8]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov ebp, dword ptr [eax + edi*1]
test ebp, ebp
je near ptr loc_7c87f4
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 014h]
xor esi, esi
test edx, edx
jle near ptr loc_7c87f4
push ebx
add ecx, 2
loc_7c876e:
cmp dword ptr [eax], 03F800000h
jge short loc_7c87e1
loc_7c8776:
mov ebx, dword ptr [eax]
xor edx, edx
cmp ebx, dword ptr [eax + 4]
jge short loc_7c879a
mov dl, byte ptr [ecx - 2]
mov bl, byte ptr [ecx - 1]
fld dword ptr [eax]
mov byte ptr [ecx - 2], bl
mov byte ptr [ecx - 1], dl
mov edx, dword ptr [eax + 4]
fstp dword ptr [eax + 4]
mov dword ptr [eax], edx
mov edx, 1
loc_7c879a:
mov ebx, dword ptr [eax + 4]
cmp ebx, dword ptr [eax + 8]
jge short loc_7c87bd
mov dl, byte ptr [ecx - 1]
mov bl, byte ptr [ecx]
fld dword ptr [eax + 4]
mov byte ptr [ecx - 1], bl
mov byte ptr [ecx], dl
mov edx, dword ptr [eax + 8]
fstp dword ptr [eax + 8]
mov dword ptr [eax + 4], edx
mov edx, 1
loc_7c87bd:
mov ebx, dword ptr [eax + 8]
cmp ebx, dword ptr [eax + 0Ch]
jge short loc_7c87dd
mov dl, byte ptr [ecx]
mov bl, byte ptr [ecx + 1]
fld dword ptr [eax + 8]
mov byte ptr [ecx], bl
mov byte ptr [ecx + 1], dl
mov edx, dword ptr [eax + 0Ch]
fstp dword ptr [eax + 0Ch]
mov dword ptr [eax + 8], edx
jmp short loc_7c8776
loc_7c87dd:
test edx, edx
jne short loc_7c8776
loc_7c87e1:
mov edx, dword ptr [edi + 014h]
add eax, 010h
inc esi
add ecx, 4
cmp esi, edx
jl near ptr loc_7c876e
pop ebx
loc_7c87f4:
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_7c880f
mov ecx, dword ptr [ebp + 4]
push offset _BonesUsedSort
push 1
push ecx
push eax
call near ptr _qsort
add esp, 010h
loc_7c880f:
mov eax, edi
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
