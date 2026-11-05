.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
extern __rwStreamWriteVersionedChunkHeader:near
public _RtDictStreamWrite
public loc_7cf4ba
public loc_7cf4db
public loc_7cf502
public loc_7cf522
public loc_7cf549
public loc_7cf555
public loc_7cf569
public loc_7cf570
public loc_7cf58d
public loc_7cf5a4
.text segment byte public use32 'CODE'
_RtDictStreamWrite:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov ebx, 010h
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListGetEnd
mov ecx, dword ptr [edi + 4]
mov ebp, eax
push ecx
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, ebp
je short loc_7cf4db
loc_7cf4ba:
mov eax, dword ptr [esi]
mov edx, dword ptr [edi]
push eax
call dword ptr [edx + 024h]
add esi, 4
add esp, 4
cmp esi, ebp
lea ebx, [ebx + eax*1 + 0Ch]
jne short loc_7cf4ba
test ebx, ebx
jne short loc_7cf4db
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_7cf4db:
mov eax, dword ptr [edi]
mov ebp, dword ptr [esp + 018h]
push 0FFFFh
push 036003h
mov ecx, dword ptr [eax + 4]
push ebx
push ecx
push ebp
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_7cf502
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7cf502:
push 0FFFFh
push 036003h
push 4
push 1
push ebp
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_7cf522
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7cf522:
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 014h], 0
push edx
call near ptr __rwSListGetEnd
mov esi, eax
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListGetBegin
add esp, 8
cmp eax, esi
je short loc_7cf555
mov ecx, dword ptr [esp + 014h]
loc_7cf549:
add eax, 4
inc ecx
cmp eax, esi
jne short loc_7cf549
mov dword ptr [esp + 014h], ecx
loc_7cf555:
lea ecx, [esp + 014h]
push 4
push ecx
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7cf570
loc_7cf569:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_7cf570:
mov edx, dword ptr [edi + 4]
push edx
call near ptr __rwSListGetEnd
mov ebx, eax
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, ebx
je short loc_7cf5a4
loc_7cf58d:
mov eax, dword ptr [esi]
mov ecx, dword ptr [edi]
push ebp
push eax
call dword ptr [ecx + 030h]
add esp, 8
test eax, eax
je short loc_7cf569
add esi, 4
cmp esi, ebx
jne short loc_7cf58d
loc_7cf5a4:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
