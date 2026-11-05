.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPedShelterAttractor16ms_displacementsE:byte
extern _rand:near
extern _twoPi:byte
extern fOne:byte
extern sub_5ee370:near
extern unk_858c7c:byte
extern unk_c09870:byte
extern unk_c09874:byte
public _ZN20CPedShelterAttractor15GetDisplacementEi
public loc_5ef450
public loc_5ef460
public loc_5ef4d0
public loc_5ef4e8
public loc_5ef4f0
public loc_5ef52e
public loc_5ef53b
public loc_5ef55d
.text segment byte public use32 'CODE'
_ZN20CPedShelterAttractor15GetDisplacementEi:
sub esp, 020h
push esi
mov esi, dword ptr ds:[unk_c09870]
test esi, esi
je short loc_5ef450
mov ecx, dword ptr ds:[unk_c09874]
sub ecx, esi
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 8], edx
jne near ptr loc_5ef55d
loc_5ef450:
push ebx
push ebp
push edi
xor edi, edi
mov dword ptr [esp + 020h], edi
mov ebp, edi
jmp short loc_5ef460
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ef460:
xor bl, bl
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[_twoPi]
fstp dword ptr [esp + 010h]
call near ptr _rand
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov esi, dword ptr ds:[unk_c09870]
test esi, esi
mov dword ptr [esp + 02Ch], ebp
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 010h]
fcos
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
mov dword ptr [esp + 024h], ecx
fsin
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 028h], edx
fstp st(0)
jne short loc_5ef4d0
xor edx, edx
jmp short loc_5ef4e8
loc_5ef4d0:
mov ecx, dword ptr ds:[unk_c09874]
sub ecx, esi
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ef4e8:
xor ecx, ecx
test edx, edx
jle short loc_5ef53b
mov edi, edi
loc_5ef4f0:
lea eax, [ecx + ecx*2]
fld dword ptr [esi + eax*4]
lea eax, [esi + eax*4]
fsub dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 01Ch]
fld dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fOne]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_5ef52e
mov bl, 1
mov ecx, edx
loc_5ef52e:
inc ecx
cmp ecx, edx
jl short loc_5ef4f0
test bl, bl
jne near ptr loc_5ef460
loc_5ef53b:
lea ecx, [esp + 024h]
push ecx
mov ecx, offset _ZN20CPedShelterAttractor16ms_displacementsE
call near ptr sub_5ee370
inc edi
cmp edi, 5
jl near ptr loc_5ef460
mov esi, dword ptr ds:[unk_c09870]
pop edi
pop ebp
pop ebx
loc_5ef55d:
mov eax, dword ptr [esp + 028h]
lea edx, [eax + eax*2]
lea eax, [esi + edx*4]
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h
.text ends
end
