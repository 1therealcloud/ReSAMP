.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aItxtChunkNotSu:byte
extern sub_7d3510:near
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7d2410
public loc_7d248a
public loc_7d24b8
public loc_7d24cf
public loc_7d2521
public loc_7d2529
public loc_7d2582
public loc_7d25c0
public loc_7d25d2
public loc_7d25e8
.text segment byte public use32 'CODE'
sub_7d2410:
push ecx
mov ecx, dword ptr [esp + 8]
push ebx
push ebp
push esi
test ecx, ecx
push edi
je near ptr loc_7d25e8
mov ebp, dword ptr [esp + 01Ch]
test ebp, ebp
je near ptr loc_7d25e8
mov edi, dword ptr [esp + 024h]
test edi, edi
je near ptr loc_7d25e8
mov eax, dword ptr [ebp + 030h]
mov esi, dword ptr [ebp + 034h]
add eax, edi
cmp eax, esi
jle short loc_7d24b8
mov ebx, dword ptr [ebp + 038h]
test ebx, ebx
je short loc_7d248a
add eax, 8
mov dword ptr [ebp + 034h], eax
shl eax, 4
push eax
push ecx
call near ptr sub_7debd0
mov ecx, esi
mov esi, ebx
shl ecx, 4
mov edx, ecx
mov edi, eax
shr ecx, 2
mov dword ptr [ebp + 038h], eax
mov eax, dword ptr [esp + 020h]
rep movsd
mov ecx, edx
push ebx
and ecx, 3
push eax
rep movsb
call near ptr sub_7dec70
mov edi, dword ptr [esp + 034h]
add esp, 010h
jmp short loc_7d24b8
loc_7d248a:
lea edx, [edi + 8]
mov dword ptr [ebp + 030h], 0
mov eax, edx
mov dword ptr [ebp + 034h], edx
shl eax, 4
push eax
push ecx
call near ptr sub_7debd0
mov dword ptr [ebp + 038h], eax
mov eax, dword ptr [ebp + 0B8h]
add esp, 8
or ah, 040h
mov dword ptr [ebp + 0B8h], eax
loc_7d24b8:
test edi, edi
jle near ptr loc_7d25e8
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 010h], edi
lea esi, [ecx + 8]
mov dword ptr [esp + 024h], esi
loc_7d24cf:
mov ebx, dword ptr [ebp + 030h]
mov ecx, dword ptr [ebp + 038h]
mov edi, dword ptr [esi - 4]
shl ebx, 4
add ebx, ecx
test edi, edi
je near ptr loc_7d25d2
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
mov edx, dword ptr [esi - 8]
not ecx
dec ecx
mov edi, ecx
test edx, edx
mov dword ptr [esp + 020h], edi
jg near ptr loc_7d25c0
mov eax, dword ptr [esi]
test eax, eax
je short loc_7d2521
cmp byte ptr [eax], 0
je short loc_7d2521
mov edi, eax
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
mov edi, dword ptr [esp + 020h]
mov dword ptr [ebx], edx
not ecx
dec ecx
mov ebp, ecx
jmp short loc_7d2529
loc_7d2521:
xor ebp, ebp
mov dword ptr [ebx], 0FFFFFFFFh
loc_7d2529:
mov eax, dword ptr [esp + 018h]
lea edx, [edi + ebp*1 + 4]
push edx
push eax
call near ptr sub_7debd0
mov ecx, edi
mov dword ptr [ebx + 4], eax
mov esi, dword ptr [esi - 4]
mov edx, ecx
mov edi, eax
mov eax, dword ptr [esp + 028h]
shr ecx, 2
rep movsd
mov ecx, edx
add esp, 8
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 4]
test ebp, ebp
mov byte ptr [eax + ecx*1], 0
mov edx, dword ptr [ebx + 4]
lea edi, [edx + eax*1 + 1]
mov dword ptr [ebx + 8], edi
je short loc_7d2582
mov eax, dword ptr [esp + 024h]
mov ecx, ebp
mov edx, ecx
mov esi, dword ptr [eax]
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_7d2582:
mov eax, dword ptr [ebx + 8]
mov esi, dword ptr [esp + 024h]
mov byte ptr [eax + ebp*1], 0
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx + 0Ch], ebp
mov ebp, eax
mov ecx, dword ptr [eax + 030h]
mov edx, dword ptr [eax + 038h]
shl ecx, 4
add ecx, edx
mov edx, dword ptr [ebx]
mov dword ptr [ecx], edx
mov edx, dword ptr [ebx + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [ebx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [ebx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [eax + 030h]
inc ecx
mov dword ptr [eax + 030h], ecx
jmp short loc_7d25d2
loc_7d25c0:
mov eax, dword ptr [esp + 018h]
push offset aItxtChunkNotSu
push eax
call near ptr sub_7d3510
add esp, 8
loc_7d25d2:
mov eax, dword ptr [esp + 010h]
add esi, 010h
dec eax
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 010h], eax
jne near ptr loc_7d24cf
loc_7d25e8:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h
.text ends
end
