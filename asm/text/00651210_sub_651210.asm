.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CVector12FromMultiplyERK7CMatrixRKS_:near
extern _eh_handler_651210:near
public sub_651210
public loc_651290
public loc_651293
public loc_651300
public loc_65134d
public loc_651382
public loc_651387
.text segment byte public use32 'CODE'
sub_651210:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_651210
push eax
mov dword ptr fs:[0], esp
sub esp, 094h
push edi
mov edi, dword ptr [esp + 0ACh]
cmp word ptr [edi + 022h], 0241h
je near ptr loc_651387
push ebp
push esi
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov esi, dword ptr [eax + 02Ch]
mov edi, dword ptr [edi + 014h]
mov dword ptr [esp + 098h], 0
mov dword ptr [esp + 09Ch], 0
lea eax, [esp + 058h]
push eax
push edi
mov dword ptr [esp + 0B0h], 0
call near ptr _Z6InvertRK7CMatrixRS_
mov ecx, dword ptr [esp + 0B8h]
mov eax, dword ptr [ecx + 014h]
add esp, 8
test eax, eax
je short loc_651290
add eax, 030h
jmp short loc_651293
loc_651290:
lea eax, [ecx + 4]
loc_651293:
push eax
lea ecx, [esp + 05Ch]
push ecx
lea ecx, [esp + 014h]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
mov edx, dword ptr [esp + 0B8h]
push edx
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 020h]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 050h], eax
xor ebp, ebp
mov dword ptr [esp + 04Ch], edx
mov dword ptr [esp + 050h], ecx
cmp word ptr [esi], bp
jle short loc_65134d
xor edi, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_651300:
mov edx, dword ptr [esi + 8]
add edx, edi
mov eax, dword ptr [edx]
mov dword ptr [esp + 024h], eax
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 02Ch], eax
mov ecx, dword ptr [esi + 8]
fld dword ptr [edi + ecx*1 + 0Ch]
lea edx, [esp + 024h]
push edx
fstp dword ptr [esp + 034h]
lea eax, [esp + 03Ch]
push eax
call near ptr _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere
add esp, 8
test al, al
jne short loc_65134d
movsx ecx, word ptr [esi]
inc ebp
add edi, 014h
cmp ebp, ecx
jl short loc_651300
loc_65134d:
movsx edx, word ptr [esi]
pop esi
cmp ebp, edx
pop ebp
lea ecx, [esp + 050h]
mov dword ptr [esp + 0A0h], 0FFFFFFFFh
je short loc_651382
call near ptr _ZN7CMatrixD2Ev
mov al, 1
pop edi
mov ecx, dword ptr [esp + 094h]
mov dword ptr fs:[0], ecx
add esp, 0A0h
ret
loc_651382:
call near ptr _ZN7CMatrixD2Ev
loc_651387:
mov ecx, dword ptr [esp + 098h]
xor al, al
pop edi
mov dword ptr fs:[0], ecx
add esp, 0A0h
ret
db 090h
.text ends
end
