.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld27FindObjectsIntersectingCubeERK7CVectorS2_PssPP7CEntitybbbbb:near
extern _ZN7CGarage18IsEntityTouching3DEP7CEntity:near
public CGarage__IsAnythingTourchingGarage
public loc_44aa22
public loc_44aa3d
public loc_44aa45
.text segment byte public use32 'CODE'
CGarage__IsAnythingTourchingGarage:
sub esp, 05Ch
push esi
push edi
push 0
mov esi, ecx
fld dword ptr [esi + 034h]
mov eax, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 028h]
push 0
push 1
push 1
push 0
fstp dword ptr [esp + 024h]
fld dword ptr [esi + 01Ch]
lea edx, [esp + 038h]
push edx
mov dword ptr [esp + 024h], eax
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + 030h]
push 010h
lea eax, [esp + 024h]
mov dword ptr [esp + 034h], ecx
push eax
lea ecx, [esp + 02Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 8]
push ecx
lea edx, [esp + 03Ch]
fstp dword ptr [esp + 044h]
push edx
call near ptr _ZN6CWorld27FindObjectsIntersectingCubeERK7CVectorS2_PssPP7CEntitybbbbb
xor edi, edi
add esp, 028h
cmp word ptr [esp + 8], di
jle short loc_44aa3d
loc_44aa22:
movsx eax, di
mov ecx, dword ptr [esp + eax*4 + 024h]
push ecx
mov ecx, esi
call near ptr _ZN7CGarage18IsEntityTouching3DEP7CEntity
test al, al
jne short loc_44aa45
inc edi
cmp di, word ptr [esp + 8]
jl short loc_44aa22
loc_44aa3d:
pop edi
mov al, 1
pop esi
add esp, 05Ch
ret
loc_44aa45:
pop edi
xor al, al
pop esi
add esp, 05Ch
ret
db 090h,090h,090h
.text ends
end
