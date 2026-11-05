.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HeapFreeBlocksNewEntry:near
public _Z10RxHeapFreeP6RxHeapPv
public loc_8098ce
public loc_8098d0
public loc_8098e5
public loc_8098e7
public loc_809919
public loc_809962
public loc_809990
public loc_8099d0
public loc_8099ec
.text segment byte public use32 'CODE'
_Z10RxHeapFreeP6RxHeapPv:
mov eax, dword ptr [esp + 8]
push esi
push edi
lea esi, [eax - 020h]
mov eax, dword ptr [eax - 020h]
test eax, eax
je short loc_8098ce
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_8098ce
mov edi, 1
jmp short loc_8098d0
loc_8098ce:
xor edi, edi
loc_8098d0:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_8098e5
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_8098e5
mov edx, 1
jmp short loc_8098e7
loc_8098e5:
xor edx, edx
loc_8098e7:
test edi, edi
je near ptr loc_809990
test edx, edx
je short loc_809962
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
push ebx
mov edx, dword ptr [ecx + 014h]
mov edi, dword ptr [ecx + 0Ch]
lea ebx, [edi + edx*8 - 8]
cmp ebx, eax
je short loc_809919
mov ebx, dword ptr [edi + edx*8 - 8]
mov dword ptr [eax], ebx
mov edx, dword ptr [edi + edx*8 - 4]
mov dword ptr [eax + 4], edx
mov dword ptr [edx + 0Ch], eax
loc_809919:
mov ebx, dword ptr [ecx + 014h]
dec ebx
mov dword ptr [ecx + 014h], ebx
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esi]
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + 8]
pop ebx
mov edi, dword ptr [eax + 8]
lea edx, [edx + ecx*1 + 040h]
add edi, edx
mov dword ptr [eax + 8], edi
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx], edx
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [esi + 4]
mov eax, dword ptr [eax + 4]
test eax, eax
je near ptr loc_8099ec
mov ecx, dword ptr [esi]
pop edi
mov dword ptr [eax], ecx
pop esi
ret
loc_809962:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [eax + 8]
add edx, 020h
add edi, edx
mov dword ptr [eax + 8], edi
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx], edx
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_8099ec
mov edx, dword ptr [esi]
pop edi
mov dword ptr [eax], edx
pop esi
ret
loc_809990:
test edx, edx
je short loc_8099d0
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 4]
add eax, 020h
add edx, eax
mov eax, ecx
mov dword ptr [esi + 8], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [esi + 0Ch], edx
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [edx + 0Ch]
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [edx + 4]
test eax, eax
mov dword ptr [esi + 4], eax
je short loc_8099ec
mov dword ptr [eax], esi
pop edi
pop esi
ret
loc_8099d0:
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr _HeapFreeBlocksNewEntry
add esp, 4
test eax, eax
je short loc_8099ec
mov dword ptr [eax + 4], esi
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax], ecx
mov dword ptr [esi + 0Ch], eax
loc_8099ec:
pop edi
pop esi
ret
db 090h
.text ends
end
