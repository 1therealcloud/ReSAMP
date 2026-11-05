.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector:near
extern fOne:byte
public sub_517770
public loc_5177e5
public loc_5177ef
public loc_517857
.text segment byte public use32 'CODE'
sub_517770:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
push esi
mov esi, ecx
je short loc_5177e5
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp ebx, eax
je near ptr loc_517857
lea eax, [esp + 8]
push eax
push ebx
mov ecx, esi
call near ptr _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector
mov eax, dword ptr [esi + 098h]
fld dword ptr [eax + 019Ch]
add eax, 019Ch
fsub dword ptr [esp + 8]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 0Ch]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 010h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esi + 044h]
fnstsw ax
test ah, 5
jp short loc_5177ef
fstp st(0)
loc_5177e5:
pop esi
xor al, al
pop ebx
add esp, 0Ch
ret 4
loc_5177ef:
fcomp dword ptr [esi + 04Ch]
fnstsw ax
test ah, 041h
je short loc_5177e5
fld dword ptr [esi + 024h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_517857
push edi
mov edi, dword ptr ds:[_ZN6CWorld13pIgnoreEntityE]
push 1
push 0
push 0
push 1
push 0
push 0
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebx
mov edx, dword ptr [esi + 098h]
push 1
lea ecx, [esp + 028h]
push ecx
add edx, 019Ch
push edx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edi
pop edi
jne short loc_517857
mov eax, dword ptr [esi + 054h]
lea ecx, [eax + 1]
mov dword ptr [esi + 054h], ecx
cmp eax, dword ptr [esi + 050h]
jg short loc_5177e5
loc_517857:
pop esi
mov al, 1
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
