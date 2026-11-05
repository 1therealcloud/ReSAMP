.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Sub:near
extern sub_5f3970:near
extern unk_86fc74:byte
public CTaskComplexMoveFollowPointRoute__m18
public loc_668efa
public loc_668efd
public loc_668f15
public loc_668f7c
public loc_668f8c
public loc_668f8f
public loc_668fb6
public loc_668fb8
public loc_668fc5
.text segment byte public use32 'CODE'
CTaskComplexMoveFollowPointRoute__m18:
sub esp, 0Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
test ebp, ebp
mov ebx, ecx
je near ptr loc_668fb8
mov eax, dword ptr [ebx + 024h]
mov ecx, dword ptr [ebx + 020h]
mov edx, dword ptr [ecx]
inc eax
cmp eax, edx
jge near ptr loc_668fb8
mov edx, dword ptr [ebp]
push esi
push edi
mov ecx, ebp
call dword ptr [edx + 4]
dec eax
je short loc_668efa
sub eax, 037h
je short loc_668efa
xor esi, esi
jmp short loc_668efd
loc_668efa:
mov esi, dword ptr [ebp + 014h]
loc_668efd:
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
sub eax, 0384h
je short loc_668f15
sub eax, 01Ah
jne near ptr loc_668fb6
loc_668f15:
mov edi, dword ptr [ebx + 8]
test edi, edi
je near ptr loc_668fb6
test esi, esi
je near ptr loc_668fb6
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86fc74]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_668fb6
mov ecx, dword ptr [edi + 018h]
mov edx, ecx
push edx
lea eax, [edi + 0Ch]
push eax
push esi
mov dword ptr [esp + 034h], ecx
call near ptr sub_5f3970
add esp, 0Ch
test al, al
je short loc_668fb6
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_668f7c
lea ecx, [esi + 4]
loc_668f7c:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_668f8c
add eax, 030h
jmp short loc_668f8f
loc_668f8c:
lea eax, [edx + 4]
loc_668f8f:
push ecx
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr CVector__Sub
fld dword ptr [eax + 4]
fld dword ptr [eax]
add esp, 0Ch
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [edi + 018h]
loc_668fb6:
pop edi
pop esi
loc_668fb8:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_668fc5
mov edx, dword ptr [ebx + 020h]
mov dword ptr [edx], eax
loc_668fc5:
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push ebp
push eax
mov eax, dword ptr [esp + 020h]
push eax
call dword ptr [edx + 018h]
pop ebp
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
