.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_:near
extern _ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern fMinusOne:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_858c84:byte
extern unk_858f9c:byte
extern unk_8717d4:byte
extern unk_8d33b4:byte
extern unk_8d33b8:byte
public _ZN13CMonsterTruck17ProcessSuspensionEv
public loc_6c840d
public loc_6c844d
public loc_6c847d
public loc_6c84df
public loc_6c851f
public loc_6c854f
public loc_6c85b4
public loc_6c85f4
public loc_6c8624
public loc_6c8688
public loc_6c868b
public loc_6c86bf
public loc_6c86e3
public loc_6c8702
public loc_6c872b
public loc_6c8739
public loc_6c8762
public loc_6c87a0
public loc_6c883b
public loc_6c8893
public loc_6c88d0
public loc_6c8909
public loc_6c8930
public loc_6c89a8
public loc_6c89f9
public loc_6c89fc
public loc_6c8ac1
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck17ProcessSuspensionEv:
sub esp, 0E8h
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 014h]
fld dword ptr [ecx + 020h]
lea ebx, [edi + 07D4h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov edx, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 070h], eax
mov dword ptr [esp + 074h], edx
fstp dword ptr [esp + 034h]
fld dword ptr [ebx]
mov eax, dword ptr [esp + 034h]
fcomp dword ptr ds:[fOne]
mov dword ptr [esp + 078h], eax
fnstsw ax
test ah, 5
jp short loc_6c844d
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6c840d
lea eax, [edi + 4]
loc_6c840d:
fld dword ptr [edi + 0724h]
fsub dword ptr [eax]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr [edi + 0728h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [edi + 072Ch]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 044h], eax
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 048h], edx
jmp short loc_6c847d
loc_6c844d:
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
loc_6c847d:
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov eax, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 080h], eax
mov dword ptr [esp + 07Ch], edx
fstp dword ptr [esp + 034h]
fld dword ptr [edi + 07D8h]
mov edx, dword ptr [esp + 034h]
fcomp dword ptr ds:[fOne]
mov dword ptr [esp + 084h], edx
fnstsw ax
test ah, 5
jp short loc_6c851f
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6c84df
lea eax, [edi + 4]
loc_6c84df:
fld dword ptr [edi + 0750h]
fsub dword ptr [eax]
fstp dword ptr [esp + 020h]
fld dword ptr [edi + 0754h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [edi + 0758h]
mov edx, dword ptr [esp + 024h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 050h], edx
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 054h], eax
jmp short loc_6c854f
loc_6c851f:
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 050h], eax
mov dword ptr [esp + 054h], edx
loc_6c854f:
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov edx, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 088h], eax
mov dword ptr [esp + 08Ch], edx
fstp dword ptr [esp + 034h]
fld dword ptr [edi + 07DCh]
mov eax, dword ptr [esp + 034h]
fcomp dword ptr ds:[fOne]
mov dword ptr [esp + 090h], eax
fnstsw ax
test ah, 5
jp short loc_6c85f4
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6c85b4
lea eax, [edi + 4]
loc_6c85b4:
fld dword ptr [edi + 077Ch]
fsub dword ptr [eax]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr [edi + 0780h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [edi + 0784h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 058h], edx
mov dword ptr [esp + 05Ch], eax
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 060h], edx
jmp short loc_6c8624
loc_6c85f4:
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 060h], eax
loc_6c8624:
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov eax, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 098h], eax
mov dword ptr [esp + 094h], edx
fstp dword ptr [esp + 034h]
fld dword ptr [edi + 07E0h]
mov edx, dword ptr [esp + 034h]
fcomp dword ptr ds:[fOne]
mov dword ptr [esp + 09Ch], edx
fnstsw ax
test ah, 5
jp short loc_6c86bf
test ecx, ecx
je short loc_6c8688
add ecx, 030h
jmp short loc_6c868b
loc_6c8688:
lea ecx, [edi + 4]
loc_6c868b:
fld dword ptr [edi + 07A8h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
fld dword ptr [edi + 07ACh]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [edi + 07B0h]
fsub dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
jmp short loc_6c86e3
loc_6c86bf:
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
loc_6c86e3:
mov dword ptr [esp + 064h], eax
lea eax, [edi + 0734h]
mov dword ptr [esp + 068h], ecx
mov dword ptr [esp + 06Ch], edx
lea ebp, [esp + 0B8h]
mov dword ptr [esp + 01Ch], eax
xor esi, esi
loc_6c8702:
fld dword ptr [ebx]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6c8762
cmp esi, 0Ch
mov eax, dword ptr [edi + 0384h]
mov ecx, dword ptr [eax + 0C0h]
mov dword ptr [esp + 038h], ecx
je short loc_6c872b
cmp esi, 024h
jne short loc_6c8739
loc_6c872b:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
loc_6c8739:
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 038h]
mov eax, dword ptr [eax + 0ACh]
push ebp
push edx
mov edx, dword ptr [ebx]
push ecx
push edx
lea ecx, [esp + esi*1 + 050h]
push ecx
lea edx, [esp + esi*1 + 084h]
push edx
push eax
mov ecx, edi
call near ptr _ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf
loc_6c8762:
mov edx, dword ptr [esp + 01Ch]
add edx, 02Ch
add esi, 0Ch
add ebp, 4
add ebx, 4
cmp esi, 030h
mov dword ptr [esp + 01Ch], edx
jl short loc_6c8702
lea ebx, [edi + 08E8h]
lea ecx, [edi + 08F8h]
lea edx, [edi + 073Ch]
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 01Ch], edx
xor esi, esi
jmp short loc_6c87a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c87a0:
sub esp, 0Ch
lea eax, [esp + esi*1 + 04Ch]
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 0B8h]
push ecx
mov ecx, edi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
lea ebp, [esp + esi*1 + 0C8h]
mov edx, ebp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [ebx]
test ecx, ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
je short loc_6c883b
mov edx, dword ptr [esp + 038h]
mov ebx, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ebx
mov ebx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], edx
lea eax, [esp + 0ACh]
push eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [ebp]
fsub dword ptr [eax]
mov ebx, dword ptr [esp + 03Ch]
fstp dword ptr [ebp]
fld dword ptr [esp + esi*1 + 0CCh]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + esi*1 + 0CCh]
fld dword ptr [esp + esi*1 + 0D0h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + esi*1 + 0D0h]
loc_6c883b:
fld dword ptr [ebx - 0114h]
mov ecx, dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_8717d4]
fnstsw ax
test ah, 5
jp short loc_6c8893
fld dword ptr [ecx]
fcomp dword ptr ds:[unk_858f9c]
fnstsw ax
test ah, 041h
jne short loc_6c8893
fld dword ptr [ecx - 8]
lea edx, [esp + esi*1 + 070h]
fchs
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fld dword ptr [ecx - 4]
mov dword ptr [edx], eax
fchs
fstp dword ptr [esp + 014h]
fld dword ptr [ecx]
mov eax, dword ptr [esp + 014h]
fchs
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx + 8], eax
loc_6c8893:
add ecx, 02Ch
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 038h]
add ebx, 4
add esi, 0Ch
add ecx, 0Ch
cmp esi, 030h
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 038h], ecx
jl near ptr loc_6c87a0
lea ebx, [esp + 0B8h]
lea ebp, [edi + 07D4h]
xor esi, esi
jmp short loc_6c88d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6c88d0:
fld dword ptr [ebp]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6c8909
lea ecx, [esp + esi*1 + 0C8h]
push ecx
mov ecx, dword ptr [ebx]
lea edx, [esp + esi*1 + 044h]
push edx
mov edx, dword ptr [edi + 0384h]
lea eax, [esp + esi*1 + 078h]
push eax
mov eax, dword ptr [edx + 0B0h]
push ecx
push eax
mov ecx, edi
call near ptr _ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_
loc_6c8909:
add esi, 0Ch
add ebp, 4
add ebx, 4
cmp esi, 030h
jl short loc_6c88d0
lea ebx, [edi + 08E8h]
lea esi, [edi + 072Ch]
mov ebp, 4
jmp short loc_6c8930
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6c8930:
fld dword ptr [ebx - 0114h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6c8ac1
mov ecx, dword ptr [ebx]
test ecx, ecx
je near ptr loc_6c8ac1
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne near ptr loc_6c8ac1
fld dword ptr [ebx - 0114h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_6c89a8
fld dword ptr ds:[fOne]
mov eax, dword ptr [ecx]
fsub dword ptr [ebx - 0114h]
push 031h
lea edx, [esi + 8]
push edx
lea edx, [esi - 8]
push edx
movzx dx, byte ptr [esi + 01Ch]
push edi
fmul dword ptr [edi + 08Ch]
fmul dword ptr ds:[unk_8d33b8]
push edx
push ecx
fstp dword ptr [esp]
call dword ptr [eax + 0E0h]
loc_6c89a8:
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_6c8ac1
lea eax, [esi + 8]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c84]
mov ecx, dword ptr [ebx]
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c84]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ecx + 014h]
test eax, eax
fstp dword ptr [esp + 014h]
je short loc_6c89f9
add eax, 030h
jmp short loc_6c89fc
loc_6c89f9:
lea eax, [ecx + 4]
loc_6c89fc:
fld dword ptr [esi - 8]
push 1
fsub dword ptr [eax]
sub esp, 0Ch
mov edx, esp
sub esp, 0Ch
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi - 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 040h]
fld dword ptr [esi]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
mov dword ptr [edx + 4], eax
fmul dword ptr ds:[unk_8d33b4]
mov eax, dword ptr [esp + 044h]
fld dword ptr ds:[unk_8d33b4]
mov dword ptr [edx + 8], eax
fmul dword ptr [esp + 030h]
mov edx, esp
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_8d33b4]
fstp dword ptr [esp + 0C4h]
fld dword ptr ds:[fOne]
fsub dword ptr [ebx - 0114h]
fstp dword ptr [esp + 038h]
fxch st(1)
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 0C8h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 0C4h]
fmul dword ptr [esp + 038h]
fld dword ptr [ecx + 08Ch]
fld dword ptr [esp + 0C8h]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
mov eax, dword ptr [esp + 048h]
fxch st(2)
mov dword ptr [edx], eax
fmul st(0), st(2)
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
fmul st(0), st(1)
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 050h]
mov eax, dword ptr [esp + 050h]
fstp st(0)
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_6c8ac1:
mov dword ptr [ebx], 0
add ebx, 4
add esi, 02Ch
dec ebp
jne near ptr loc_6c8930
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E8h
ret
db 090h
.text ends
end
