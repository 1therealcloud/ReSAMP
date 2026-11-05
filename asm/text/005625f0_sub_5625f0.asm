.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZNK4CPed7IsAliveEv:near
public sub_5625f0
public loc_562616
public loc_56264e
public loc_562651
public loc_56268c
public loc_562690
public loc_5626b0
public loc_5626d9
public loc_562703
public loc_562706
public loc_562741
public loc_562749
.text segment byte public use32 'CODE'
sub_5625f0:
push ecx
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
mov dword ptr [esp + 010h], 0
je near ptr loc_562690
mov ebp, edi
imul ebp, ebp, 07C4h
loc_562616:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 07C4h
test cl, cl
js short loc_56268c
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_56268c
cmp dword ptr [esi + 0598h], 6
jne short loc_56268c
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_56268c
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_56264e
add eax, 030h
jmp short loc_562651
loc_56264e:
lea eax, [esi + 4]
loc_562651:
fld dword ptr [esp + 018h]
fsub dword ptr [eax]
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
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
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_56268c
inc dword ptr [esp + 010h]
loc_56268c:
test edi, edi
jne short loc_562616
loc_562690:
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr [ebx + 8]
test edi, edi
je near ptr loc_562749
mov ebp, edi
imul ebp, ebp, 0A18h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5626b0:
mov ecx, dword ptr [ebx + 4]
mov al, byte ptr [edi + ecx*1 - 1]
dec edi
sub ebp, 0A18h
test al, al
js short loc_562741
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_562741
test byte ptr [esi + 0428h], 1
jne short loc_5626d9
cmp word ptr [esi + 022h], 01F1h
jne short loc_562741
loc_5626d9:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_562741
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 4
je short loc_562741
cmp al, 5
je short loc_562741
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_562703
add eax, 030h
jmp short loc_562706
loc_562703:
lea eax, [esi + 4]
loc_562706:
fld dword ptr [esp + 018h]
fsub dword ptr [eax]
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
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
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_562741
inc dword ptr [esp + 010h]
loc_562741:
test edi, edi
jne near ptr loc_5626b0
loc_562749:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
