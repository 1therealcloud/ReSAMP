.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix10SetRotateZEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_43e460:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
public sub_43e460
public loc_43e4fc
public loc_43e611
public loc_43e627
public loc_43e629
public loc_43e62b
.text segment byte public use32 'CODE'
sub_43e460:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_43e460
push eax
mov dword ptr fs:[0], esp
sub esp, 074h
push esi
mov esi, ecx
fld dword ptr [esi + 01Ch]
push edi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_43e4fc
mov ecx, dword ptr [esp + 08Ch]
fld dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
fcom dword ptr [esi + 8]
mov dword ptr [esp + 0Ch], eax
fnstsw ax
test ah, 5
jnp near ptr loc_43e627
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_43e629
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jnp near ptr loc_43e629
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
je near ptr loc_43e629
fld dword ptr [ecx + 8]
fsub dword ptr [esi + 018h]
fabs
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_43e629
mov al, 1
jmp near ptr loc_43e62b
loc_43e4fc:
fld dword ptr [esi + 0Ch]
mov edi, dword ptr [esp + 08Ch]
fsub dword ptr [esi + 014h]
xor eax, eax
mov dword ptr [esp + 074h], eax
mov dword ptr [esp + 078h], eax
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esi + 014h]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 010h]
fsub dword ptr [esi + 8]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esi + 8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [edi + 8]
fld dword ptr [edi + 4]
fsub dword ptr [esp + 8]
fld dword ptr [edi]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 01Ch]
push ecx
lea ecx, [esp + 038h]
mov dword ptr [esp + 088h], eax
call near ptr _ZN7CMatrix10SetRotateZEf
lea edx, [esp + 010h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax + 4]
fadd dword ptr [esp + 028h]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 8]
fstp dword ptr [esp + 01Ch]
mov eax, edx
fld dword ptr [esp + 020h]
mov dword ptr [esp + 024h], edx
fadd dword ptr [esp + 014h]
mov dword ptr [esp + 024h], eax
add esp, 0Ch
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jnp short loc_43e611
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
je short loc_43e611
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jnp short loc_43e611
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
je short loc_43e611
fld dword ptr [edi + 8]
fsub dword ptr [esi + 018h]
fabs
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_43e611
lea ecx, [esp + 034h]
mov dword ptr [esp + 084h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov al, 1
jmp short loc_43e62b
loc_43e611:
lea ecx, [esp + 034h]
mov dword ptr [esp + 084h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp short loc_43e629
loc_43e627:
fstp st(0)
loc_43e629:
xor al, al
loc_43e62b:
mov ecx, dword ptr [esp + 07Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 080h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
