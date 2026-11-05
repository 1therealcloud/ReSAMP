.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9cBuoyancy12PreCalcSetupEP9CPhysicalf:near
extern _ZN9cBuoyancy17CalcBuoyancyForceEP9CPhysicalP7CVectorS3_:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_6c34e0:near
extern sub_6c3b00:near
extern unk_871664:byte
public _ZN9cBuoyancy15ProcessBuoyancyEP9CPhysicalfP7CVectorS3_
public loc_6c3f09
public loc_6c3f0c
public loc_6c3f77
public loc_6c3f7a
public loc_6c3fb8
public loc_6c3fd7
public loc_6c4053
public loc_6c4056
public loc_6c40d1
public loc_6c40d9
public loc_6c4102
public loc_6c410e
public loc_6c411b
.text segment byte public use32 'CODE'
_ZN9cBuoyancy15ProcessBuoyancyEP9CPhysicalfP7CVectorS3_:
sub esp, 024h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
mov edi, ecx
je short loc_6c3f09
add eax, 030h
jmp short loc_6c3f0c
loc_6c3f09:
lea eax, [esi + 4]
loc_6c3f0c:
mov ebx, dword ptr [esi + 040h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push 0
shr ebx, 01Bh
and ebx, 0FFFFFF01h
push ebx
lea ebp, [edi + 064h]
push ebp
push eax
push edx
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je near ptr loc_6c411b
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [edi + 0Ch]
call near ptr _ZN7CMatrixaSERKS_
mov ecx, dword ptr [esp + 03Ch]
push ecx
push esi
mov ecx, edi
call near ptr _ZN9cBuoyancy12PreCalcSetupEP9CPhysicalf
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
jne near ptr loc_6c40d1
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [esi + 014h]
xor ecx, ecx
cmp eax, ecx
je short loc_6c3f77
add eax, 030h
jmp short loc_6c3f7a
loc_6c3f77:
lea eax, [esi + 4]
loc_6c3f7a:
fld dword ptr [ebp]
fsub dword ptr [eax + 8]
mov byte ptr [edi + 098h], 1
fsub dword ptr ds:[fMinusOne]
fmul dword ptr ds:[unk_871664]
fstp dword ptr [edi + 0BCh]
fld dword ptr [edi + 0BCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6c3fb8
mov dword ptr [edi + 0BCh], 03F800000h
jmp short loc_6c3fd7
loc_6c3fb8:
fld dword ptr [edi + 0BCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6c3fd7
mov dword ptr [edi + 0BCh], ecx
mov byte ptr [edi + 098h], cl
loc_6c3fd7:
fld dword ptr [edi + 0BCh]
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
lea eax, [edi + 0C0h]
mov dword ptr [eax], edx
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], edx
fnstsw ax
test ah, 041h
jne near ptr loc_6c40d9
fld dword ptr [edi + 0BCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6c40d9
mov eax, dword ptr [esi + 014h]
cmp eax, ecx
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
je short loc_6c4053
add eax, 030h
jmp short loc_6c4056
loc_6c4053:
lea eax, [esi + 4]
loc_6c4056:
fld dword ptr [ebp]
mov ecx, esi
fsub dword ptr [eax + 8]
lea eax, [esp + 028h]
push eax
fstp dword ptr [esp + 028h]
call near ptr CPlaceable__getTopVector
fld dword ptr [eax]
push 1
fchs
sub esp, 0Ch
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr [eax + 4]
mov ecx, esp
fchs
mov dword ptr [ecx], edx
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
fchs
mov eax, dword ptr [esp + 02Ch]
sub esp, 0Ch
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
mov ebx, esp
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
mov dword ptr [ebx + 8], edx
sub esp, 0Ch
mov ebx, esp
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
push esi
mov ecx, edi
mov dword ptr [ebx + 8], edx
call near ptr sub_6c34e0
jmp short loc_6c40d9
loc_6c40d1:
push esi
mov ecx, edi
call near ptr sub_6c3b00
loc_6c40d9:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
push eax
push ecx
push esi
mov ecx, edi
call near ptr _ZN9cBuoyancy17CalcBuoyancyForceEP9CPhysicalP7CVectorS3_
movzx edx, al
mov al, byte ptr [edi + 0BAh]
test al, al
mov dword ptr [esp + 038h], edx
fild dword ptr [esp + 038h]
je short loc_6c410e
fstp st(0)
loc_6c4102:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 010h
loc_6c410e:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c4102
loc_6c411b:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 024h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
