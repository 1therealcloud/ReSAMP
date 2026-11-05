.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fZero:byte
extern unk_87100c:byte
extern unk_871010:byte
extern unk_871014:byte
extern unk_8d3174:byte
extern unk_8d3178:byte
extern unk_8d317c:byte
extern unk_8d31c0:byte
extern unk_8d33a8:byte
extern unk_8d33c0:byte
public _ZN11CAutomobile23AddMovingCollisionSpeedER7CVector
public loc_6a1f21
public loc_6a1f88
public loc_6a1fb6
public loc_6a1fd1
public loc_6a1fea
public loc_6a2002
public loc_6a2054
public loc_6a20fe
public loc_6a2100
public loc_6a210c
public loc_6a2125
.text segment byte public use32 'CODE'
_ZN11CAutomobile23AddMovingCollisionSpeedER7CVector:
sub esp, 044h
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
shr al, 3
test al, al
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
je short loc_6a1f21
cmp al, 9
je short loc_6a1f21
cmp byte ptr [esi + 04A4h], 2
jne near ptr loc_6a2100
cmp word ptr [esi + 086Ch], 0
jne short loc_6a1f21
cmp word ptr [esi + 086Eh], 0
je near ptr loc_6a2100
loc_6a1f21:
movzx eax, word ptr [esi + 086Ch]
fld dword ptr ds:[fZero]
movzx ecx, word ptr [esi + 086Eh]
mov dword ptr [esp + 4], eax
sub eax, ecx
cmp eax, 064h
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 8], ecx
jg near ptr loc_6a2125
cmp eax, -064h
jl near ptr loc_6a2125
mov cx, word ptr [esi + 022h]
cmp cx, 0196h
jne short loc_6a1f88
mov eax, dword ptr [esi + 06A0h]
test eax, eax
je short loc_6a1f88
fstp st(0)
fld dword ptr ds:[unk_8d33a8]
jmp short loc_6a1fea
loc_6a1f88:
cmp cx, 01BBh
jne short loc_6a1fb6
mov edx, dword ptr ds:[unk_8d3174]
fstp st(0)
mov eax, dword ptr ds:[unk_8d3178]
fld dword ptr ds:[unk_87100c]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr ds:[unk_8d317c]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], edx
jmp short loc_6a2002
loc_6a1fb6:
cmp cx, 01E6h
jne short loc_6a1fd1
mov eax, dword ptr [esi + 0698h]
test eax, eax
je short loc_6a1fd1
fstp st(0)
fld dword ptr ds:[unk_871010]
jmp short loc_6a1fea
loc_6a1fd1:
cmp cx, 0250h
jne short loc_6a2002
mov eax, dword ptr [esi + 06A8h]
test eax, eax
je short loc_6a2002
fstp st(0)
fld dword ptr ds:[unk_8d33c0]
loc_6a1fea:
mov edx, dword ptr [eax + 040h]
add eax, 040h
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], eax
loc_6a2002:
cmp cx, 0212h
jne short loc_6a2054
fstp st(0)
mov esi, dword ptr [esi + 014h]
fild dword ptr [esp + 4]
add esi, 020h
fisub dword ptr [esp + 8]
fdiv dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871014]
fmul dword ptr ds:[unk_8d31c0]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
jmp near ptr loc_6a210c
loc_6a2054:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6a20fe
fild dword ptr [esp + 4]
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 0Ch]
push ecx
fisub dword ptr [esp + 0Ch]
push eax
lea edx, [esp + 02Ch]
push edx
fdiv dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov esi, dword ptr [esi + 014h]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 4]
lea ecx, [esp + 024h]
push ecx
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
lea edx, [esp + 040h]
push esi
push edx
mov dword ptr [esp + 02Ch], eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [esp + 068h]
fld dword ptr [ecx + 8]
lea edx, [esp + 054h]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx]
lea ecx, [esp + 024h]
fsub dword ptr [eax]
lea eax, [esp + 03Ch]
push eax
push ecx
fstp dword ptr [esp + 044h]
push edx
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 050h]
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax]
mov dword ptr [esp + 030h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], ecx
mov eax, dword ptr [eax + 8]
add esp, 024h
jmp short loc_6a210c
loc_6a20fe:
fstp st(0)
loc_6a2100:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 0Ch]
loc_6a210c:
mov esi, dword ptr [esp + 04Ch]
push edi
mov edi, esi
mov dword ptr [edi], edx
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 8], eax
pop edi
mov eax, esi
pop esi
add esp, 044h
ret 8
loc_6a2125:
mov eax, dword ptr [esp + 04Ch]
fstp st(0)
mov edx, dword ptr [esp + 0Ch]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
pop esi
add esp, 044h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
