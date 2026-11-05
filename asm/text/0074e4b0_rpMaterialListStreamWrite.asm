.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpMaterialStreamGetSize:near
extern _RpMaterialStreamWrite:near
extern _RwStreamWriteInt32:near
extern __rwStreamWriteVersionedChunkHeader:near
public __rpMaterialListStreamWrite
public loc_74e4cb
public loc_74e4d9
public loc_74e4e5
public loc_74e4e6
public loc_74e4fc
public loc_74e504
public loc_74e527
public loc_74e550
public loc_74e560
public loc_74e567
public loc_74e570
public loc_74e578
public loc_74e589
public loc_74e58e
public loc_74e5aa
public loc_74e5b3
public loc_74e5bb
public loc_74e5cc
public loc_74e5d1
public loc_74e5ec
public loc_74e5f4
.text segment byte public use32 'CODE'
__rpMaterialListStreamWrite:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
mov eax, dword ptr [ebx + 4]
lea ebp, [ebx + 4]
xor esi, esi
push edi
test eax, eax
lea edi, [eax*4 + 010h]
jle short loc_74e504
loc_74e4cb:
test esi, esi
mov ecx, esi
je short loc_74e4e5
mov eax, dword ptr [ebx]
mov edx, dword ptr [eax + esi*4]
lea eax, [eax + esi*4]
loc_74e4d9:
sub eax, 4
dec ecx
cmp dword ptr [eax], edx
je short loc_74e4e6
test ecx, ecx
jne short loc_74e4d9
loc_74e4e5:
dec ecx
loc_74e4e6:
test ecx, ecx
jge short loc_74e4fc
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx + esi*4]
push edx
call near ptr _RpMaterialStreamGetSize
add esp, 4
lea edi, [edi + eax*1 + 0Ch]
loc_74e4fc:
mov eax, dword ptr [ebp]
inc esi
cmp esi, eax
jl short loc_74e4cb
loc_74e504:
push 0FFFFh
push 036003h
push edi
mov edi, dword ptr [esp + 024h]
push 8
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_74e527
pop edi
pop esi
pop ebp
pop ebx
ret
loc_74e527:
mov eax, dword ptr [ebp]
push 0FFFFh
push 036003h
lea eax, [eax*4 + 4]
push eax
push 1
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_74e550
pop edi
pop esi
pop ebp
pop ebx
ret
loc_74e550:
push 4
push ebp
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_74e567
loc_74e560:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_74e567:
mov eax, dword ptr [ebp]
xor esi, esi
test eax, eax
jle short loc_74e5aa
loc_74e570:
test esi, esi
mov eax, esi
je short loc_74e589
mov ecx, dword ptr [ebx]
loc_74e578:
dec eax
mov dword ptr [esp + 014h], eax
mov edx, dword ptr [ecx + eax*4]
cmp edx, dword ptr [ecx + esi*4]
je short loc_74e58e
test eax, eax
jne short loc_74e578
loc_74e589:
dec eax
mov dword ptr [esp + 014h], eax
loc_74e58e:
lea eax, [esp + 014h]
push 4
push eax
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_74e560
mov eax, dword ptr [ebp]
inc esi
cmp esi, eax
jl short loc_74e570
loc_74e5aa:
mov eax, dword ptr [ebp]
xor esi, esi
test eax, eax
jle short loc_74e5f4
loc_74e5b3:
test esi, esi
mov eax, esi
je short loc_74e5cc
mov ecx, dword ptr [ebx]
loc_74e5bb:
dec eax
mov dword ptr [esp + 014h], eax
mov edx, dword ptr [ecx + eax*4]
cmp edx, dword ptr [ecx + esi*4]
je short loc_74e5d1
test eax, eax
jne short loc_74e5bb
loc_74e5cc:
dec eax
mov dword ptr [esp + 014h], eax
loc_74e5d1:
test eax, eax
jge short loc_74e5ec
mov eax, dword ptr [ebx]
push edi
mov ecx, dword ptr [eax + esi*4]
push ecx
call near ptr _RpMaterialStreamWrite
add esp, 8
test eax, eax
je near ptr loc_74e560
loc_74e5ec:
mov eax, dword ptr [ebp]
inc esi
cmp esi, eax
jl short loc_74e5b3
loc_74e5f4:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
