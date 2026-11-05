.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CCollision29CheckCameraCollisionBuildingsEiiP7CColBoxP10CColSphereS3_S3_:near
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern __ftol2:near
extern _rand:near
extern g_blendDist_:byte
extern unk_8595ec:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b6f9b4:byte
public _ZN6CPlane22FindPlaneCreationCoorsEP7CVectorS1_PfS2_b
public loc_6cd0bb
public loc_6cd0cb
public loc_6cd0f0
public loc_6cd24a
public loc_6cd258
public loc_6cd2c4
public loc_6cd2ce
.text segment byte public use32 'CODE'
_ZN6CPlane22FindPlaneCreationCoorsEP7CVectorS1_PfS2_b:
sub esp, 080h
mov al, byte ptr [esp + 094h]
test al, al
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
je short loc_6cd0bb
mov dword ptr [esp + 4], 043AA0000h
mov dword ptr [esp + 8], 043480000h
jmp short loc_6cd0cb
loc_6cd0bb:
mov dword ptr [esp + 4], 0430C0000h
mov dword ptr [esp + 8], 041C80000h
loc_6cd0cb:
push ebx
mov ebx, dword ptr [esp + 094h]
push ebp
mov ebp, dword ptr [esp + 094h]
push esi
mov esi, dword ptr [esp + 094h]
push edi
mov edi, dword ptr [esp + 094h]
jmp short loc_6cd0f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6cd0f0:
cmp dword ptr [esp + 010h], 01F4h
jge near ptr loc_6cd2ce
call near ptr _rand
cdq
mov ecx, 0168h
idiv ecx
push -1
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
lea edx, [esp + 04Ch]
push edx
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esp + 024h]
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
call near ptr _rand
and eax, 0Fh
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
lea ecx, [esp + 05Ch]
push -1
push ecx
fiadd dword ptr [esp + 020h]
fadd dword ptr [esp + 028h]
fstp dword ptr [ebx]
fld dword ptr [esp + 02Ch]
fcos
fmul dword ptr [esp + 024h]
fadd dword ptr [edi]
fstp dword ptr [edi]
fld dword ptr [esp + 02Ch]
fsin
fmul dword ptr [esp + 024h]
fadd dword ptr [edi + 4]
fstp dword ptr [edi + 4]
fld dword ptr [edi + 8]
fadd dword ptr [ebx]
fstp dword ptr [edi + 8]
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr [eax]
mov edx, esi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
call near ptr _rand
and eax, 01Fh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
fadd dword ptr ds:[g_blendDist_]
fld dword ptr ds:[unk_b6f9ac]
fmul st(0), st(1)
fld dword ptr ds:[unk_b6f9b0]
fmul st(0), st(2)
fstp dword ptr [esp + 038h]
fld dword ptr ds:[unk_b6f9b4]
fmul st(0), st(2)
fstp dword ptr [esp + 03Ch]
fadd dword ptr [esi]
fstp st(1)
fst dword ptr [esi]
fld dword ptr [esp + 038h]
fadd dword ptr [esi + 4]
fst dword ptr [esi + 4]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esi + 8]
fst dword ptr [esi + 8]
fadd dword ptr [ebx]
fstp dword ptr [esi + 8]
fsub dword ptr [edi + 4]
add esp, 8
fstp dword ptr [esp + 4]
fsub dword ptr [edi]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [ebp]
add esp, 8
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
fld dword ptr [esi]
fsub dword ptr [edi]
fld dword ptr [esi + 4]
fsub dword ptr [edi + 4]
fld dword ptr [esi + 8]
fsub dword ptr [edi + 8]
fstp dword ptr [esp + 044h]
fxch st(1)
fadd dword ptr [esi]
fstp dword ptr [esp + 030h]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 044h]
fadd dword ptr [esi + 8]
fstp dword ptr [esp + 038h]
jae short loc_6cd24a
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_6cd258
loc_6cd24a:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_6cd258:
push 0FFh
push 0
push 0
push edi
push 041700000h
lea ecx, [esp + 074h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0
push 0
push 0
push 0
push 0
push 0
push 1
lea ecx, [esp + 04Ch]
push ecx
push edi
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_6cd2c4
fld dword ptr [edi + 4]
lea edx, [esp + 060h]
push edx
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 080h]
push edx
call near ptr __ftol2
fld dword ptr [edi]
push eax
call near ptr __ftol2
push eax
call near ptr _ZN10CCollision29CheckCameraCollisionBuildingsEiiP7CColBoxP10CColSphereS3_S3_
add esp, 018h
test al, al
je short loc_6cd2ce
loc_6cd2c4:
add dword ptr [esp + 010h], 0Ah
jmp near ptr loc_6cd0f0
loc_6cd2ce:
fld dword ptr [ebx]
pop edi
fadd dword ptr ds:[g_blendDist_]
fstp dword ptr [ebx]
fld dword ptr [esi + 8]
fadd dword ptr ds:[g_blendDist_]
fstp dword ptr [esi + 8]
pop esi
pop ebp
pop ebx
add esp, 080h
ret
db 090h
.text ends
end
