.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HeapFreeBlocksNewEntry:near
extern _RxHeapAlloc:near
extern _Z10RwErrorSetP7RwError:near
extern _Z10RxHeapFreeP6RxHeapPv:near
extern _Z8_rwerroriz:near
public _RxHeapRealloc
public loc_809d8c
public loc_809db1
public loc_809dd4
public loc_809de8
public loc_809df4
public loc_809e35
public loc_809e63
public loc_809ea4
public loc_809eac
.text segment byte public use32 'CODE'
_RxHeapRealloc:
mov eax, dword ptr [esp + 0Ch]
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
lea edi, [eax + 01Fh]
mov eax, dword ptr [ebp - 018h]
lea esi, [ebp - 020h]
and edi, 0FFFFFFE0h
mov ecx, edi
sub ecx, eax
test ecx, ecx
jle near ptr loc_809e63
mov ebx, dword ptr [esi + 4]
test ebx, ebx
je near ptr loc_809df4
mov edx, dword ptr [ebx + 0Ch]
test edx, edx
je near ptr loc_809df4
mov ebx, dword ptr [ebx + 8]
lea ebp, [ebx + 020h]
cmp ebp, ecx
jb near ptr loc_809df4
lea ebx, [ebx + eax*1 + 020h]
mov eax, ebx
sub eax, edi
cmp eax, 0100h
jae short loc_809db1
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 0Ch]
lea ebp, [edi + ecx*8 - 8]
cmp ebp, edx
je short loc_809d8c
mov ebp, dword ptr [edi + ecx*8 - 8]
mov dword ptr [edx], ebp
mov ecx, dword ptr [edi + ecx*8 - 4]
mov dword ptr [edx + 4], ecx
mov dword ptr [ecx + 0Ch], edx
loc_809d8c:
mov edx, dword ptr [eax + 014h]
dec edx
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [esi + 8], ebx
mov eax, dword ptr [edx + 4]
test eax, eax
mov dword ptr [esi + 4], eax
je short loc_809de8
mov dword ptr [eax], esi
mov eax, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_809db1:
lea eax, [esi + edi*1 + 020h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esi + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax], esi
sub edx, ecx
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [esi + 4]
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
mov dword ptr [eax + 4], ecx
je short loc_809dd4
mov dword ptr [ecx], eax
loc_809dd4:
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 4], eax
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx], edx
loc_809de8:
mov eax, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_809df4:
mov ebp, dword ptr [esp + 01Ch]
push edi
push ebp
call near ptr _RxHeapAlloc
mov ebx, eax
add esp, 8
test ebx, ebx
je short loc_809e35
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esp + 020h]
mov edx, ecx
mov esi, eax
mov edi, ebx
push eax
shr ecx, 2
rep movsd
mov ecx, edx
push ebp
and ecx, 3
rep movsb
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
mov eax, ebx
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_809e35:
push edi
push 080000013h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_809e63:
neg ecx
mov ebx, ecx
cmp ebx, 0100h
jl short loc_809eac
mov ecx, dword ptr [esp + 01Ch]
push ecx
call near ptr _HeapFreeBlocksNewEntry
add esp, 4
test eax, eax
je short loc_809eac
lea ecx, [esi + edi*1 + 020h]
add ebx, -020h
mov dword ptr [ecx + 8], ebx
mov dword ptr [ecx], esi
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 4], edx
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [ecx + 4]
test edx, edx
je short loc_809ea4
mov dword ptr [edx], ecx
loc_809ea4:
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax], ecx
loc_809eac:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
