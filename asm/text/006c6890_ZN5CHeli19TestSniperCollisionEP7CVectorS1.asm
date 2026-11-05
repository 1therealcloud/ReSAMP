.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CCollision10DistToLineEPK7CVectorS2_S2_:near
extern _ZN5CHeli20NumberOfSearchLightsE:byte
extern _ZN5CHeli6pHelisE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern _rand:near
extern g_blendDistInv_:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c98:byte
public _ZN5CHeli19TestSniperCollisionEP7CVectorS1_
public loc_6c68f0
public loc_6c699e
public loc_6c69ae
.text segment byte public use32 'CODE'
_ZN5CHeli19TestSniperCollisionEP7CVectorS1_:
sub esp, 018h
push ebx
push ebp
mov ebp, dword ptr [esp + 024h]
push edi
mov edi, dword ptr [esp + 02Ch]
fld dword ptr [edi]
xor bl, bl
fsub dword ptr [ebp]
fstp dword ptr [esp + 0Ch]
fld dword ptr [edi + 4]
fsub dword ptr [ebp + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [edi + 8]
fsub dword ptr [ebp + 8]
fld st(0)
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b8c]
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_6c69ae
push esi
mov esi, offset _ZN5CHeli6pHelisE
loc_6c68f0:
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_6c699e
test dword ptr [eax + 040h], 040000h
jne near ptr loc_6c699e
lea ecx, [esp + 010h]
mov dword ptr [esp + 010h], 0BEDC28F6h
mov dword ptr [esp + 014h], 03FBEB852h
mov dword ptr [esp + 018h], 03FC00000h
mov edx, dword ptr [eax + 014h]
push ecx
push edx
lea eax, [esp + 024h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
lea ecx, [esp + 028h]
push ecx
push edi
push ebp
call near ptr _ZN10CCollision10DistToLineEPK7CVectorS2_S2_
fcomp dword ptr ds:[unk_858c98]
add esp, 018h
fnstsw ax
test ah, 5
jp short loc_6c699e
call near ptr _rand
cmp eax, 03FFFh
setl al
movzx edx, al
mov eax, dword ptr [esi]
mov dword ptr [esp + 030h], edx
push 0
push -1
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b1c]
fsub dword ptr ds:[g_blendDistInv_]
fstp dword ptr [eax + 08ACh]
mov ecx, dword ptr [esi]
mov ebx, dword ptr [ecx]
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi]
add esp, 4
push eax
call dword ptr [ebx + 0A4h]
mov edx, dword ptr [esi]
mov byte ptr [edx + 09B9h], 0
mov bl, 1
loc_6c699e:
add esi, 4
cmp esi, offset _ZN5CHeli20NumberOfSearchLightsE
jl near ptr loc_6c68f0
pop esi
loc_6c69ae:
pop edi
pop ebp
mov al, bl
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
