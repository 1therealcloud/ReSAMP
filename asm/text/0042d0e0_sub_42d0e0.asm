.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern fOne:byte
extern fZero:byte
extern sub_425b30:near
extern sub_425f70:near
extern unk_858b34:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_858f40:byte
extern unk_858ffc:byte
public sub_42d0e0
public loc_42d12d
public loc_42d137
public loc_42d14d
public loc_42d154
public loc_42d15e
public loc_42d168
public loc_42d172
public loc_42d1ed
public loc_42d207
public loc_42d271
public loc_42d27b
public loc_42d2f2
public loc_42d2f4
public loc_42d362
public loc_42d394
public loc_42d3bf
public loc_42d3c3
public loc_42d3da
public loc_42d3dc
public loc_42d3de
public loc_42d4b3
public loc_42d4c9
public loc_42d4e0
.text segment byte public use32 'CODE'
sub_42d0e0:
sub esp, 030h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 048h]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 020h], eax
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_42d12d
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
jmp short loc_42d137
loc_42d12d:
fstp st(0)
mov dword ptr [esp + 01Ch], 03F800000h
loc_42d137:
mov esi, dword ptr [esp + 044h]
fstp st(0)
mov ebx, dword ptr [esi + 014h]
test ebx, ebx
je short loc_42d14d
lea edx, [ebx + 030h]
mov dword ptr [esp + 048h], edx
jmp short loc_42d154
loc_42d14d:
lea eax, [esi + 4]
mov dword ptr [esp + 048h], eax
loc_42d154:
test ecx, ecx
lea ebp, [ecx + 030h]
jne short loc_42d15e
lea ebp, [edi + 4]
loc_42d15e:
test ebx, ebx
lea edx, [ebx + 030h]
jne short loc_42d168
lea edx, [esi + 4]
loc_42d168:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d172
lea eax, [edi + 4]
loc_42d172:
fld dword ptr [edx + 4]
mov ecx, dword ptr [esp + 048h]
fsub dword ptr [eax + 4]
fmul dword ptr [esp + 020h]
fld dword ptr [ecx]
fsub dword ptr [ebp]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_42d4e0
test ebx, ebx
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858b34]
mov dword ptr [esp + 024h], 0
fstp dword ptr [esp + 048h]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 018h]
jne short loc_42d1ed
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_42d1ed:
mov ebx, dword ptr [esi + 014h]
test ebx, ebx
jne short loc_42d207
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_42d207:
fld dword ptr [ebx + 014h]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + 010h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 028h], edx
fmul dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 028h]
mov eax, edx
fmul dword ptr [esp + 028h]
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
faddp st(1), st(0)
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], edx
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_42d271
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp dword ptr [esp + 034h]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
jmp short loc_42d27b
loc_42d271:
fstp st(0)
mov dword ptr [esp + 034h], 03F800000h
loc_42d27b:
fld dword ptr [esp + 048h]
lea eax, [esp + 034h]
fsub dword ptr [esp + 044h]
push eax
lea ecx, [esp + 020h]
push ecx
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
push edx
push eax
push edi
push esi
call near ptr sub_425f70
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 05Ch]
add esp, 018h
lea ecx, [esp + 01Ch]
fchs
push ecx
lea edx, [esp + 038h]
push edx
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 020h]
fchs
fstp dword ptr [esp]
push esi
push edi
call near ptr sub_425b30
fld dword ptr [esp + 060h]
fcomp st(1)
add esp, 018h
fnstsw ax
test ah, 5
jnp short loc_42d2f2
fstp dword ptr [esp + 048h]
jmp short loc_42d2f4
loc_42d2f2:
fstp st(0)
loc_42d2f4:
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_42d4e0
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[unk_858ce8]
fnstsw ax
test ah, 5
jp near ptr loc_42d3de
mov dl, byte ptr [edi + 03DBh]
lea eax, [edi + 0420h]
or dl, 1
push eax
mov ecx, esi
mov byte ptr [edi + 03DBh], dl
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 050h]
fld dword ptr [esp + 048h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_42d362
mov eax, dword ptr [esp + 04Ch]
fstp st(0)
mov dword ptr [eax], 0
jmp short loc_42d3de
loc_42d362:
fld dword ptr ds:[unk_858b3c]
fmul st(0), st(1)
fld dword ptr [esp + 048h]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_42d394
mov ecx, dword ptr [esp + 04Ch]
fld dword ptr [ecx]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_42d3da
fld dword ptr ds:[fOne]
jmp short loc_42d3dc
loc_42d394:
fld dword ptr [esp + 048h]
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_858ffc]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_42d3bf
fstp st(0)
mov dword ptr [esp + 048h], 0
jmp short loc_42d3c3
loc_42d3bf:
fstp dword ptr [esp + 048h]
loc_42d3c3:
fld dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 04Ch]
fmul dword ptr [esp + 050h]
fcom dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_42d3dc
fstp st(0)
loc_42d3da:
fld dword ptr [ecx]
loc_42d3dc:
fstp dword ptr [ecx]
loc_42d3de:
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_42d4e0
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp near ptr loc_42d4e0
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_42d4e0
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ebx, dword ptr [edi + 03B0h]
mov edx, eax
sub edx, ebx
cmp edx, 03A98h
jbe near ptr loc_42d4e0
sub eax, dword ptr [esi + 03B0h]
cmp eax, 03A98h
jbe near ptr loc_42d4e0
mov ebx, dword ptr [edi + 014h]
mov ecx, esi
call near ptr CPlaceable__GetMatrix
mov ebp, eax
mov eax, dword ptr [edi + 014h]
mov ecx, esi
mov dword ptr [esp + 048h], eax
call near ptr CPlaceable__GetMatrix
fld dword ptr [eax + 014h]
mov ecx, dword ptr [esp + 048h]
fmul dword ptr [ecx + 014h]
push 0
fld dword ptr [ebp + 010h]
push -1
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 050h]
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_42d4e0
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_42d4e0
cmp edi, esi
jae short loc_42d4e0
fld dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858cc4]
fcom dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_42d4b3
fstp st(0)
fld dword ptr [ecx]
loc_42d4b3:
fstp dword ptr [ecx]
mov dl, byte ptr [edi + 036h]
and dl, 0F8h
cmp dl, 010h
jne short loc_42d4c9
push edi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_42d4c9:
mov byte ptr [edi + 03B9h], 2
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 03E8h
mov dword ptr [edi + 03BCh], eax
loc_42d4e0:
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
