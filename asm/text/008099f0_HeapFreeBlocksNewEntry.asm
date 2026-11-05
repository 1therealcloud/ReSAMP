.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _HeapFreeBlocksNewEntry
public loc_809a5f
public loc_809a68
public loc_809a73
public loc_809a7f
public loc_809a82
.text segment byte public use32 'CODE'
_HeapFreeBlocksNewEntry:
sub esp, 8
push ebx
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov ebx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 010h]
mov edi, dword ptr [esi + 0Ch]
cmp eax, ebx
ja short loc_809a82
add eax, 020h
push 01030409h
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr ds:[_RwEngineInstance]
shl eax, 3
push eax
push edi
call dword ptr [ecx + 013Ch]
mov edi, eax
add esp, 0Ch
test edi, edi
jne short loc_809a68
mov edx, dword ptr [esi + 010h]
mov dword ptr [esp + 0Ch], 1
shl edx, 3
push edx
push 080000013h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
mov eax, dword ptr [esi + 010h]
add esp, 0Ch
add eax, -020h
mov dword ptr [esi + 010h], eax
loc_809a5f:
mov eax, edi
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_809a68:
cmp edi, dword ptr [esi + 0Ch]
je short loc_809a7f
test ebx, ebx
jbe short loc_809a7f
mov eax, edi
loc_809a73:
mov ecx, dword ptr [eax + 4]
mov dword ptr [ecx + 0Ch], eax
add eax, 8
dec ebx
jne short loc_809a73
loc_809a7f:
mov dword ptr [esi + 0Ch], edi
loc_809a82:
test edi, edi
je short loc_809a5f
mov ecx, dword ptr [esi + 014h]
lea eax, [edi + ecx*8]
inc ecx
mov dword ptr [esi + 014h], ecx
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
