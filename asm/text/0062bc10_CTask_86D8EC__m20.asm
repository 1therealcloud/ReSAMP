.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_621100:near
extern sub_626ac0:near
public CTask_86D8EC__m20
public loc_62bc26
public loc_62bc55
public loc_62bc7b
public loc_62bc91
public loc_62bca9
public loc_62bcac
public loc_62bd00
public loc_62bd37
public loc_62bd4e
public loc_62bd69
public loc_62bd87
public loc_62bdab
public loc_62bdae
public loc_62bdfe
public loc_62be12
public loc_62be21
.text segment byte public use32 'CODE'
CTask_86D8EC__m20:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_62bc26
xor eax, eax
pop esi
add esp, 0Ch
ret 4
loc_62bc26:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 038Bh
jg near ptr loc_62bd69
je near ptr loc_62bd4e
sub eax, 0CAh
je short loc_62bc91
dec eax
je short loc_62bc55
sub eax, 029h
jne near ptr loc_62be21
loc_62bc55:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 040h]
test ah, 1
je short loc_62bc7b
mov edx, dword ptr [esp + 018h]
push edx
push 0CBh
mov ecx, esi
call near ptr sub_626ac0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bc7b:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bc91:
mov edi, dword ptr [esp + 018h]
push edi
mov ecx, esi
call near ptr sub_621100
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_62bca9
add eax, 030h
jmp short loc_62bcac
loc_62bca9:
lea eax, [edi + 4]
loc_62bcac:
mov edx, dword ptr [esi + 01Ch]
push eax
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 010h]
push ecx
mov dword ptr [esp + 024h], edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fcompp
fnstsw ax
test ah, 5
jp short loc_62bd37
test dword ptr [edi + 046Ch], 0200000h
jne short loc_62bd00
push edi
push 038Bh
mov ecx, esi
call near ptr sub_626ac0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bd00:
mov eax, dword ptr [esi + 034h]
cmp eax, -1
je near ptr loc_62be12
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, eax
cmp edx, 0BB8h
jbe near ptr loc_62be12
push edi
push 0516h
mov ecx, esi
call near ptr sub_626ac0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bd37:
push edi
push 03FBh
mov ecx, esi
call near ptr sub_626ac0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bd4e:
mov eax, dword ptr [esp + 018h]
push eax
push 03FBh
mov ecx, esi
call near ptr sub_626ac0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bd69:
cmp eax, 03FBh
je short loc_62bd87
cmp eax, 0516h
jne near ptr loc_62be21
xor edi, edi
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bd87:
mov edi, dword ptr [esp + 018h]
test dword ptr [edi + 046Ch], 0200000h
jne short loc_62be12
push edi
mov ecx, esi
call near ptr sub_621100
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_62bdab
add eax, 030h
jmp short loc_62bdae
loc_62bdab:
lea eax, [edi + 4]
loc_62bdae:
fld dword ptr [esi + 010h]
mov ecx, esi
fsub dword ptr [eax]
push edi
fld dword ptr [esi + 014h]
fsub dword ptr [eax + 4]
fld dword ptr [esi + 018h]
fsub dword ptr [eax + 8]
fld dword ptr [esi + 01Ch]
fld st(1)
fmul st(0), st(2)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_62bdfe
push 038Bh
call near ptr sub_626ac0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62bdfe:
push 0CAh
call near ptr sub_626ac0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62be12:
push edi
push 0CAh
mov ecx, esi
call near ptr sub_626ac0
mov edi, eax
loc_62be21:
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
