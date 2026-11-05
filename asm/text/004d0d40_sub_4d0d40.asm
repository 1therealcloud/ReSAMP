.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern unk_858bfc:byte
extern unk_859044:byte
extern unk_85c6d4:byte
public sub_4d0d40
public loc_4d0d6d
public loc_4d0d80
public loc_4d0d95
public loc_4d0e55
public loc_4d0e5d
public loc_4d0e73
public loc_4d0e90
public loc_4d0f08
public loc_4d0f1e
public loc_4d0f34
public loc_4d0f3c
.text segment byte public use32 'CODE'
sub_4d0d40:
push esi
mov esi, ecx
mov ax, word ptr [esi + 6]
test ax, ax
je near ptr loc_4d0f3c
mov cl, byte ptr [esi + 4]
push ebx
mov ebx, dword ptr [esp + 0Ch]
shr cl, 1
test cl, 1
push ebp
push edi
je near ptr loc_4d0e55
test ebx, ebx
je short loc_4d0d6d
mov edi, ebx
jmp short loc_4d0d80
loc_4d0d6d:
movsx edx, ax
shl edx, 5
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov edi, eax
loc_4d0d80:
mov eax, dword ptr [esi + 8]
xor edx, edx
cmp word ptr [esi + 6], dx
jle near ptr loc_4d0f08
lea ecx, [edi + 01Ch]
add eax, 0Eh
loc_4d0d95:
movsx ebp, word ptr [eax - 0Eh]
mov dword ptr [esp + 014h], ebp
inc edx
add eax, 010h
fild dword ptr [esp + 014h]
add ecx, 020h
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 03Ch]
movsx ebp, word ptr [eax - 01Ch]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 038h]
movsx ebp, word ptr [eax - 01Ah]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 034h]
movsx ebp, word ptr [eax - 018h]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 030h]
movsx ebp, word ptr [eax - 016h]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859044]
fstp dword ptr [ecx - 02Ch]
movsx ebp, word ptr [eax - 014h]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_85c6d4]
fstp dword ptr [ecx - 028h]
movsx ebp, word ptr [eax - 012h]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_85c6d4]
fstp dword ptr [ecx - 024h]
movsx ebp, word ptr [eax - 010h]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_85c6d4]
fstp dword ptr [ecx - 020h]
movsx ebp, word ptr [esi + 6]
cmp edx, ebp
jl near ptr loc_4d0d95
jmp near ptr loc_4d0f08
loc_4d0e55:
test ebx, ebx
je short loc_4d0e5d
mov edi, ebx
jmp short loc_4d0e73
loc_4d0e5d:
movsx eax, ax
lea edx, [eax + eax*4]
shl edx, 2
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov edi, eax
loc_4d0e73:
mov eax, dword ptr [esi + 8]
xor edx, edx
cmp word ptr [esi + 6], dx
jle near ptr loc_4d0f08
lea ecx, [edi + 8]
add eax, 4
jmp short loc_4d0e90
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4d0e90:
movsx ebp, word ptr [eax - 4]
mov dword ptr [esp + 014h], ebp
inc edx
add eax, 0Ah
fild dword ptr [esp + 014h]
add ecx, 014h
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 01Ch]
movsx ebp, word ptr [eax - 0Ch]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 018h]
movsx ebp, word ptr [eax - 0Ah]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 014h]
movsx ebp, word ptr [eax - 8]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx - 010h]
movsx ebp, word ptr [eax - 6]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859044]
fstp dword ptr [ecx - 0Ch]
movsx ebp, word ptr [esi + 6]
cmp edx, ebp
jl short loc_4d0e90
loc_4d0f08:
mov al, byte ptr [esi + 4]
shr al, 3
test al, 1
jne short loc_4d0f1e
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4d0f1e:
mov dword ptr [esi + 8], edi
pop edi
pop ebp
test ebx, ebx
pop ebx
je short loc_4d0f34
or byte ptr [esi + 4], 8
and byte ptr [esi + 4], 0FBh
pop esi
ret 4
loc_4d0f34:
and byte ptr [esi + 4], 0F7h
and byte ptr [esi + 4], 0FBh
loc_4d0f3c:
pop esi
ret 4
.text ends
end
