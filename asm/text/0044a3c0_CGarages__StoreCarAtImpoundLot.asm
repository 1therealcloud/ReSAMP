.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStoredCar8StoreCarEP8CVehicle:near
extern _ZN8CGarages10NumGaragesE:byte
extern _ZN8CGarages16aCarsInSafeHouseE:byte
extern _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi:near
extern _ZN8CGarages8aGaragesE:byte
extern unk_96c094:byte
public CGarages__StoreCarAtImpoundLot
public loc_44a3f0
public loc_44a410
public loc_44a413
public loc_44a43f
public loc_44a441
public loc_44a47b
public loc_44a483
public loc_44a48e
public loc_44a4b5
public loc_44a4c0
public loc_44a4c1
.text segment byte public use32 'CODE'
CGarages__StoreCarAtImpoundLot:
sub esp, 010h
push esi
push edi
mov edi, dword ptr ds:[_ZN8CGarages10NumGaragesE]
or esi, 0FFFFFFFFh
xor edx, edx
test edi, edi
mov dword ptr [esp + 8], 047C34FF3h
jbe near ptr loc_44a4c1
push ebx
mov ebx, dword ptr [esp + 020h]
mov ecx, offset _ZN8CGarages8aGaragesE
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_44a3f0:
mov al, byte ptr [ecx + 04Ch]
cmp al, 021h
jb short loc_44a441
cmp al, 023h
ja short loc_44a441
fld dword ptr [ecx]
mov eax, dword ptr [ebx + 014h]
test eax, eax
fld dword ptr [ecx + 4]
fstp dword ptr [esp + 014h]
je short loc_44a410
add eax, 030h
jmp short loc_44a413
loc_44a410:
lea eax, [ebx + 4]
loc_44a413:
fsubr dword ptr [eax]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_44a43f
fstp dword ptr [esp + 0Ch]
mov esi, edx
jmp short loc_44a441
loc_44a43f:
fstp st(0)
loc_44a441:
inc edx
add ecx, 0D8h
cmp edx, edi
jb short loc_44a3f0
test esi, esi
jl short loc_44a4c0
imul esi, esi, 0D8h
movzx eax, byte ptr [esi + unk_96c094]
push eax
xor ecx, ecx
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add eax, offset _ZN8CGarages16aCarsInSafeHouseE
add esp, 4
cmp word ptr [eax + 012h], cx
jbe short loc_44a47b
mov ecx, 1
loc_44a47b:
cmp word ptr [eax + 052h], 0
jbe short loc_44a483
inc ecx
loc_44a483:
cmp word ptr [eax + 092h], 0
jbe short loc_44a48e
inc ecx
loc_44a48e:
cmp ecx, 3
jne short loc_44a4b5
lea edx, [eax + 040h]
mov ecx, 010h
mov esi, edx
mov edi, eax
rep movsd
lea esi, [eax + 080h]
mov ecx, 010h
mov edi, edx
rep movsd
mov ecx, 2
loc_44a4b5:
shl ecx, 6
push ebx
add ecx, eax
call near ptr _ZN10CStoredCar8StoreCarEP8CVehicle
loc_44a4c0:
pop ebx
loc_44a4c1:
pop edi
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
