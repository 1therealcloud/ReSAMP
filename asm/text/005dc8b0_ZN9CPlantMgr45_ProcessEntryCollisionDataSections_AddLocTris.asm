.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15TransformPointsP5RwV3diRK7CMatrixPKS_:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN12CPlantLocTri3AddERK5RwV3dS2_S2_hhhh:near
extern _ZN12CPlantLocTri7ReleaseEv:near
extern _ZN14SurfaceInfos_c13CreatesPlantsEj:near
extern _ZN14SurfaceInfos_c14CreatesObjectsEj:near
extern _ZN15ProcObjectMan_c20ProcessTriangleAddedEP12CPlantLocTri:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK14CCollisionData16GetTrianglePointER7CVectori:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern g_procObjMan:byte
extern g_surfaceInfos:byte
extern unk_858b8c:byte
extern unk_859040:byte
extern unk_859aa4:byte
extern unk_c03984:byte
public _ZN9CPlantMgr45_ProcessEntryCollisionDataSections_AddLocTrisEP17CPlantColEntEntryRK7CVectoriii
public loc_5dc900
public loc_5dc91b
public loc_5dc9a2
public loc_5dcca3
public loc_5dccdc
public loc_5dcd44
public loc_5dcd60
public loc_5dcd64
public loc_5dcd76
public loc_5dcd77
.text segment byte public use32 'CODE'
_ZN9CPlantMgr45_ProcessEntryCollisionDataSections_AddLocTrisEP17CPlantColEntEntryRK7CVectoriii:
sub esp, 0E8h
mov eax, dword ptr [esp + 0ECh]
mov ecx, dword ptr [eax]
push edi
mov dword ptr [esp + 020h], ecx
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
test edi, edi
mov dword ptr [esp + 01Ch], edi
je near ptr loc_5dcd77
mov eax, dword ptr [esp + 0100h]
push ebx
mov ebx, dword ptr [esp + 0100h]
cmp ebx, eax
jg near ptr loc_5dcd76
push ebp
mov ebp, dword ptr [esp + 0FCh]
push esi
jmp short loc_5dc900
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5dc900:
mov eax, dword ptr [esp + 0104h]
cmp eax, 0FAFAFAFAh
je short loc_5dc91b
mov ecx, ebx
and ecx, 7
cmp eax, ecx
jne near ptr loc_5dcd64
loc_5dc91b:
mov edx, dword ptr [esp + 0FCh]
mov eax, dword ptr [edx + 4]
cmp dword ptr [eax + ebx*4], 0
jne near ptr loc_5dcd64
mov eax, dword ptr ds:[unk_c03984]
test eax, eax
je near ptr loc_5dcd64
mov ecx, dword ptr [edi + 018h]
movzx edx, word ptr [ecx + ebx*8]
lea esi, [ecx + ebx*8]
push edx
lea eax, [esp + 0D8h]
push eax
mov ecx, edi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
movzx ecx, word ptr [esi + 2]
push ecx
lea edx, [esp + 0E4h]
push edx
mov ecx, edi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
movzx eax, word ptr [esi + 4]
push eax
lea ecx, [esp + 0F0h]
push ecx
mov ecx, edi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
jne short loc_5dc9a2
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esp + 02Ch]
mov edx, dword ptr [eax + 014h]
push edx
lea ecx, [eax + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
mov ecx, dword ptr [esp + 02Ch]
loc_5dc9a2:
mov ecx, dword ptr [ecx + 014h]
lea eax, [esp + 0D4h]
push eax
push ecx
lea edx, [esp + 06Ch]
push 3
push edx
call near ptr _Z15TransformPointsP5RwV3diRK7CMatrixPKS_
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 074h]
add esp, 010h
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 068h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 06Ch]
fstp dword ptr [esp + 0A0h]
fld dword ptr [esp + 07Ch]
fadd st(0), st(2)
fstp dword ptr [esp + 0BCh]
fld dword ptr [esp + 080h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 084h]
fadd dword ptr [esp + 0A0h]
fld dword ptr [esp + 0BCh]
fmul dword ptr ds:[unk_859040]
fstp dword ptr [esp + 08Ch]
fxch st(1)
fmul dword ptr ds:[unk_859040]
fstp dword ptr [esp + 090h]
fmul dword ptr ds:[unk_859040]
fld dword ptr [ebp]
fsub dword ptr [esp + 064h]
fld dword ptr [ebp + 4]
fsub dword ptr [esp + 068h]
fld dword ptr [ebp + 8]
fsub dword ptr [esp + 06Ch]
fld dword ptr [ebp]
fsub dword ptr [esp + 070h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 4]
fsub dword ptr [esp + 074h]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
fsub dword ptr [esp + 078h]
fstp dword ptr [esp + 024h]
fld dword ptr [ebp]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [ebp + 4]
fsub dword ptr [esp + 080h]
fstp dword ptr [esp + 014h]
fld dword ptr [ebp + 8]
fsub dword ptr [esp + 084h]
fstp dword ptr [esp + 018h]
fld dword ptr [ebp]
fsub dword ptr [esp + 08Ch]
fstp dword ptr [esp + 058h]
fld dword ptr [ebp + 4]
fsub dword ptr [esp + 090h]
fstp dword ptr [esp + 05Ch]
fld dword ptr [ebp + 8]
fsub st(0), st(4)
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(3)
fld dword ptr [esp + 020h]
fadd st(0), st(3)
fld dword ptr [esp + 024h]
fadd st(0), st(3)
fstp dword ptr [esp + 0B8h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 0B8h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 0D0h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 0D0h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 010h]
fadd st(0), st(3)
fld dword ptr [esp + 014h]
fadd st(0), st(3)
fld dword ptr [esp + 018h]
fadd st(0), st(3)
fstp dword ptr [esp + 0ACh]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 0ACh]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 054h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp near ptr loc_5dcca3
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jnp near ptr loc_5dcca3
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jnp near ptr loc_5dcca3
fld dword ptr [esp + 060h]
fmul dword ptr [esp + 060h]
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 05Ch]
faddp st(1), st(0)
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 058h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jnp short loc_5dcca3
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 044h]
faddp st(1), st(0)
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jnp short loc_5dcca3
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jnp short loc_5dcca3
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jp near ptr loc_5dcd64
loc_5dcca3:
movzx eax, byte ptr [esi + 6]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c13CreatesPlantsEj
movzx ecx, byte ptr [esi + 6]
push ecx
mov ecx, offset g_surfaceInfos
mov byte ptr [esp + 040h], al
call near ptr _ZN14SurfaceInfos_c14CreatesObjectsEj
mov cl, byte ptr [esp + 03Ch]
test cl, cl
mov byte ptr [esp + 088h], al
jne short loc_5dccdc
test al, al
je near ptr loc_5dcd64
loc_5dccdc:
mov edx, dword ptr [esp + 088h]
mov eax, dword ptr [esp + 03Ch]
mov edi, dword ptr ds:[unk_c03984]
push edx
xor ecx, ecx
mov cl, byte ptr [esi + 7]
xor edx, edx
mov dl, byte ptr [esi + 6]
push eax
lea eax, [esp + 084h]
push ecx
lea ecx, [esp + 07Ch]
push edx
push eax
push ecx
lea edx, [esp + 07Ch]
push edx
mov ecx, edi
call near ptr _ZN12CPlantLocTri3AddERK5RwV3dS2_S2_hhhh
test eax, eax
je short loc_5dcd60
mov eax, dword ptr [esp + 0FCh]
mov ecx, dword ptr [eax + 4]
mov dword ptr [ecx + ebx*4], edi
test byte ptr [edi + 048h], 2
je short loc_5dcd60
push edi
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_c20ProcessTriangleAddedEP12CPlantLocTri
test al, al
mov al, byte ptr [edi + 048h]
je short loc_5dcd44
or al, 4
mov byte ptr [edi + 048h], al
jmp short loc_5dcd60
loc_5dcd44:
test al, 1
jne short loc_5dcd60
mov ecx, edi
call near ptr _ZN12CPlantLocTri7ReleaseEv
mov edx, dword ptr [esp + 0FCh]
mov eax, dword ptr [edx + 4]
mov dword ptr [eax + ebx*4], 0
loc_5dcd60:
mov edi, dword ptr [esp + 028h]
loc_5dcd64:
mov eax, dword ptr [esp + 010Ch]
inc ebx
cmp ebx, eax
jle near ptr loc_5dc900
pop esi
pop ebp
loc_5dcd76:
pop ebx
loc_5dcd77:
pop edi
add esp, 0E8h
ret
db 090h
.text ends
end
