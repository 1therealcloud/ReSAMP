.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
extern sub_419f00:near
extern sub_532d40:near
public _ZN10CCollision29CheckCameraCollisionBuildingsEiiP7CColBoxP10CColSphereS3_S3_
public loc_41a83b
public loc_41a853
public loc_41a885
public loc_41a88a
public loc_41a8a0
public loc_41a8ce
public loc_41a96c
public loc_41a979
.text segment byte public use32 'CODE'
_ZN10CCollision29CheckCameraCollisionBuildingsEiiP7CColBoxP10CColSphereS3_S3_:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
sub esp, 020h
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 077h
jl short loc_41a83b
mov ecx, 077h
loc_41a83b:
mov eax, dword ptr [esp + 028h]
xor edx, edx
test eax, eax
setle dl
dec edx
and eax, edx
cmp eax, 077h
jl short loc_41a853
mov eax, 077h
loc_41a853:
imul eax, eax, 078h
push ebx
push ebp
add eax, ecx
mov ebp, dword ptr [eax*8 + _ZN6CWorld11ms_aSectorsE]
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push 0
push -1
xor bl, bl
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_41a885
test byte ptr [eax + 043h], 1
mov byte ptr [esp + 02Ch], 1
jne short loc_41a88a
loc_41a885:
mov byte ptr [esp + 02Ch], 0
loc_41a88a:
test ebp, ebp
je near ptr loc_41a979
push esi
push edi
mov edi, dword ptr [esp + 040h]
jmp short loc_41a8a0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_41a8a0:
mov esi, dword ptr [ebp]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
je near ptr loc_41a96c
mov word ptr [esi + 02Ch], ax
mov al, byte ptr [esp + 034h]
test al, al
je short loc_41a8ce
mov ecx, esi
call near ptr sub_532d40
test al, al
jne near ptr loc_41a96c
loc_41a8ce:
cmp dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], esi
je near ptr loc_41a96c
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 024h]
push 0FFh
push 0
push 0
lea ecx, [esp + 01Ch]
push ecx
mov ecx, esi
mov dword ptr [esp + 048h], eax
call near ptr _ZNK7CEntity14GetBoundCentreEv
mov edx, dword ptr [esp + 044h]
push eax
push edx
lea ecx, [esp + 030h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
fld dword ptr [edi]
fsub dword ptr [esp + 01Ch]
fld dword ptr [edi + 4]
fsub dword ptr [esp + 020h]
fld dword ptr [edi + 8]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd dword ptr [edi + 0Ch]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_41a96c
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 044h]
push esi
push eax
push ecx
call near ptr sub_419f00
add esp, 0Ch
test al, al
je short loc_41a96c
mov bl, 1
loc_41a96c:
mov ebp, dword ptr [ebp + 4]
test ebp, ebp
jne near ptr loc_41a8a0
pop edi
pop esi
loc_41a979:
pop ebp
mov al, bl
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
