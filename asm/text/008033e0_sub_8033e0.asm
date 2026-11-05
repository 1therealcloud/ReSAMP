.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a65c:byte
public sub_8033e0
public loc_803437
public loc_80343c
public loc_80345b
public loc_80345e
public loc_80346f
public loc_80349a
public loc_803506
public loc_803511
public loc_80351c
.text segment byte public use32 'CODE'
sub_8033e0:
sub esp, 014h
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
push 012h
lea ecx, [esp + 011h]
push eax
push ecx
mov byte ptr [esp + 018h], 02Eh
call dword ptr [edx + 0FCh]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 018h]
xor ebx, ebx
push eax
mov byte ptr [esp + 02Fh], bl
call dword ptr [ecx + 0128h]
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
add esp, 010h
xor ebp, ebp
mov esi, dword ptr [edx + eax*1 + 021Ch]
cmp esi, ebx
je short loc_80346f
jmp short loc_80343c
loc_803437:
mov eax, dword ptr ds:[_RwEngineInstance]
loc_80343c:
cmp ebp, ebx
jne near ptr loc_803506
lea ecx, [esp + 0Ch]
push ecx
push esi
call dword ptr [eax + 0114h]
add esp, 8
test eax, eax
jne short loc_80345b
mov ebp, esi
jmp short loc_80345e
loc_80345b:
mov esi, dword ptr [esi + 030h]
loc_80345e:
cmp esi, ebx
jne short loc_803437
cmp ebp, ebx
jne near ptr loc_803506
mov eax, dword ptr ds:[_RwEngineInstance]
loc_80346f:
mov edx, dword ptr ds:[unk_c9a65c]
push 030406h
mov ecx, dword ptr [edx + eax*1 + 0218h]
push ecx
call dword ptr [eax + 0144h]
mov ebp, eax
add esp, 8
cmp ebp, ebx
jne short loc_80349a
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 014h
ret
loc_80349a:
mov edx, dword ptr [esp + 024h]
push edi
mov ecx, 5
lea esi, [esp + 010h]
mov edi, ebp
push 012h
rep movsd
lea esi, [ebp + 014h]
lea eax, [ebp + 015h]
push edx
push eax
mov byte ptr [esi], 02Eh
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 0FCh]
mov byte ptr [ebp + 027h], bl
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0124h]
mov dword ptr [ebp + 028h], ebx
mov dword ptr [ebp + 02Ch], ebx
mov eax, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 010h
mov edx, dword ptr [eax + ecx*1 + 021Ch]
mov dword ptr [ebp + 030h], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
pop edi
mov dword ptr [ecx + eax*1 + 021Ch], ebp
loc_803506:
mov eax, dword ptr [esp + 028h]
cmp eax, ebx
je short loc_803511
mov dword ptr [ebp + 028h], eax
loc_803511:
mov eax, dword ptr [esp + 02Ch]
cmp eax, ebx
je short loc_80351c
mov dword ptr [ebp + 02Ch], eax
loc_80351c:
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
