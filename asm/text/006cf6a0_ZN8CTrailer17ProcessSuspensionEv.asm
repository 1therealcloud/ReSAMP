.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile17ProcessSuspensionEv:near
extern _ZN11CAutomobile19ProcessCarWheelPairEiifP7CVectorS1_fffb:near
extern _ZN14CDamageManager14SetWheelStatusEij:near
extern _ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_:near
extern _ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern fMinusOne:byte
extern unk_858b1c:byte
extern unk_858c84:byte
extern unk_858f9c:byte
extern unk_8d3464:byte
extern unk_8d3468:byte
extern unk_c1cb28:byte
public _ZN8CTrailer17ProcessSuspensionEv
public loc_6cf704
public loc_6cf750
public loc_6cf7b9
public loc_6cf7bc
public loc_6cf815
public loc_6cf840
public loc_6cf89b
public loc_6cf8c0
public loc_6cf959
public loc_6cf979
public loc_6cf9c0
public loc_6cfa2f
public loc_6cfa31
public loc_6cfaa9
.text segment byte public use32 'CODE'
_ZN8CTrailer17ProcessSuspensionEv:
sub esp, 05Ch
push ebx
push ebp
push esi
push edi
mov esi, ecx
call near ptr _ZN11CAutomobile17ProcessSuspensionEv
cmp dword ptr [esi + 09ECh], 0C47A0000h
je near ptr loc_6cfaa9
xor eax, eax
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 024h], 0
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], 0
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 02Ch], 0
mov edi, dword ptr [esp + 02Ch]
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 020h], eax
loc_6cf704:
mov ebp, dword ptr [esp + 030h]
lea ebx, [esp + eax*1 + 054h]
mov dword ptr [ebx], edx
mov dword ptr [ebx + 4], ecx
mov dword ptr [ebx + 8], edi
lea ebx, [esp + eax*1 + 03Ch]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
add eax, 0Ch
cmp eax, 018h
mov dword ptr [ebx + 8], ebp
jl short loc_6cf704
lea ecx, [esp + 01Ch]
lea ebp, [esp + 03Ch]
mov dword ptr [esp + 010h], ecx
lea ebx, [esi + 09E0h]
lea edi, [esi + 0990h]
mov dword ptr [esp + 014h], 2
loc_6cf750:
fld dword ptr [ebx]
fcomp dword ptr [esi + 09F0h]
fnstsw ax
test ah, 5
jp near ptr loc_6cf815
fld dword ptr [esi + 09F0h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne near ptr loc_6cf815
fld dword ptr [ebx]
mov eax, dword ptr [esi + 014h]
test eax, eax
fdiv dword ptr [esi + 09F0h]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
je short loc_6cf7b9
add eax, 030h
jmp short loc_6cf7bc
loc_6cf7b9:
lea eax, [esi + 4]
loc_6cf7bc:
fld dword ptr [edi - 8]
mov edx, ebp
fsub dword ptr [eax]
fstp dword ptr [esp + 030h]
fld dword ptr [edi - 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 034h]
fld dword ptr [edi]
mov ecx, dword ptr [esp + 034h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 010h]
push ecx
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 01Ch]
lea edx, [edi + 8]
push edx
mov edx, dword ptr ds:[unk_8d3464]
push 03F800000h
push eax
push ebp
lea ecx, [esp + 038h]
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf
loc_6cf815:
add dword ptr [esp + 010h], 4
mov eax, dword ptr [esp + 014h]
add ebx, 4
add edi, 02Ch
add ebp, 0Ch
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_6cf750
lea ebx, [esi + 09E0h]
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6cf840:
fld dword ptr [ebx]
fcomp dword ptr [esi + 09F0h]
fnstsw ax
test ah, 5
jp short loc_6cf89b
fld dword ptr [esi + 09F0h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6cf89b
sub esp, 0Ch
lea eax, [esp + edi*1 + 048h]
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 03Ch]
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
lea edx, [esp + edi*1 + 054h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
loc_6cf89b:
add edi, 0Ch
add ebx, 4
cmp edi, 018h
jl short loc_6cf840
lea eax, [esi + 09E0h]
lea ebx, [esp + 01Ch]
mov dword ptr [esp + 014h], eax
lea ebp, [esi + 09A0h]
xor edi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6cf8c0:
fld dword ptr [eax]
fcomp dword ptr [esi + 09F0h]
fnstsw ax
test ah, 5
jp near ptr loc_6cf979
fld dword ptr [esi + 09F0h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne near ptr loc_6cf979
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
add eax, 020h
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax + 4]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [ebp]
fcomp dword ptr ds:[unk_858f9c]
fnstsw ax
test ah, 041h
jne short loc_6cf959
fld dword ptr [ebp - 8]
fchs
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
fld dword ptr [ebp - 4]
mov dword ptr [esp + 024h], ecx
fchs
fstp dword ptr [esp + 034h]
fld dword ptr [ebp]
mov edx, dword ptr [esp + 034h]
fchs
mov dword ptr [esp + 028h], edx
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 02Ch], eax
loc_6cf959:
lea ecx, [esp + edi*1 + 054h]
push ecx
mov ecx, dword ptr [ebx]
lea edx, [esp + edi*1 + 040h]
push edx
mov edx, dword ptr ds:[unk_8d3468]
lea eax, [esp + 02Ch]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_
loc_6cf979:
mov eax, dword ptr [esp + 014h]
add edi, 0Ch
add eax, 4
add ebp, 02Ch
add ebx, 4
cmp edi, 018h
mov dword ptr [esp + 014h], eax
jl near ptr loc_6cf8c0
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 0Ah
je near ptr loc_6cfaa9
cmp al, 0Bh
je near ptr loc_6cfaa9
lea eax, [esi + 09E0h]
xor edi, edi
lea ebp, [esi + 05A0h]
mov dword ptr [esp + 014h], eax
xor ebx, ebx
loc_6cf9c0:
push edi
mov ecx, ebp
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
mov byte ptr [esp + edi*1 + 010h], al
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax]
fcomp dword ptr [esi + 09F0h]
fnstsw ax
test ah, 5
jp short loc_6cfa2f
fld dword ptr [esi + 09F0h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6cfa2f
sub esp, 0Ch
lea ecx, [esp + ebx*1 + 048h]
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
lea edx, [esp + 03Ch]
push edx
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
lea ecx, [esp + ebx*1 + 054h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
push 0
jmp short loc_6cfa31
loc_6cfa2f:
push 2
loc_6cfa31:
mov ecx, ebp
push edi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
mov edx, dword ptr [esp + 014h]
add edx, 4
add ebx, 0Ch
inc edi
cmp ebx, 018h
mov dword ptr [esp + 014h], edx
jl near ptr loc_6cf9c0
mov ecx, dword ptr [esi + 0384h]
fld dword ptr ds:[unk_c1cb28]
fmul dword ptr [ecx + 028h]
push 1
push 0447A0000h
push 0
fmul dword ptr ds:[unk_858c84]
push ecx
lea edx, [esp + 04Ch]
lea eax, [esp + 064h]
fstp dword ptr [esp]
push edx
push eax
push 0
push 1
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessCarWheelPairEiifP7CVectorS1_fffb
mov bx, word ptr [esp + 010h]
movzx ecx, bl
push ecx
push 0
mov ecx, ebp
call near ptr _ZN14CDamageManager14SetWheelStatusEij
movzx edx, bh
push edx
push 1
mov ecx, ebp
call near ptr _ZN14CDamageManager14SetWheelStatusEij
loc_6cfaa9:
pop edi
pop esi
pop ebp
pop ebx
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
