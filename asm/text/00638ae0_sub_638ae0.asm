.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern dummy_6331F0:near
extern sub_5ebe50:near
extern sub_6fa840:near
extern unk_c3ab00:byte
public sub_638ae0
public loc_638b12
public loc_638b20
public loc_638b34
public loc_638bad
public loc_638bc2
.text segment byte public use32 'CODE'
sub_638ae0:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov eax, dword ptr [eax + 4]
push eax
mov dword ptr [esp + 8], esi
call near ptr sub_6fa840
mov ecx, dword ptr [eax]
add esp, 4
test ecx, ecx
mov dword ptr [esp + 0Ch], eax
jle near ptr loc_638bc2
push ebx
push ebp
xor ecx, ecx
push edi
mov dword ptr [esp + 014h], ecx
jmp short loc_638b20
loc_638b12:
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 018h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_638b20:
mov edx, dword ptr [esi + 01Ch]
lea esi, [edx + ecx*1 + 4]
and esi, 080000003h
jns short loc_638b34
dec esi
or esi, 0FFFFFFFCh
inc esi
loc_638b34:
lea ecx, [esi + esi*8]
lea edi, [eax + ecx*4 + 4]
cmp dword ptr [edi], -1
je short loc_638bad
mov eax, dword ptr [edi + 010h]
cmp eax, -1
je short loc_638bad
shl eax, 6
add eax, offset unk_c3ab00
push 0
push eax
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ebe50
mov ebx, eax
test ebx, ebx
je short loc_638bad
mov eax, dword ptr [ebx + 047Ch]
push 0F6h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov ebp, eax
test ebp, ebp
je short loc_638bad
mov eax, dword ptr [ebp + 010h]
test eax, eax
jne short loc_638bad
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx + 010h]
test eax, eax
jne short loc_638bad
push edi
push 1
mov ecx, edx
push ebx
mov dword ptr [ecx + 01Ch], esi
call near ptr dummy_6331F0
mov eax, dword ptr [esp + 020h]
push edi
push 0
push eax
mov ecx, ebp
call near ptr dummy_6331F0
loc_638bad:
mov ecx, dword ptr [esp + 014h]
inc ecx
cmp ecx, 4
mov dword ptr [esp + 014h], ecx
jl near ptr loc_638b12
pop edi
pop ebp
pop ebx
loc_638bc2:
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
