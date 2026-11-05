.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern fOne:byte
extern sub_40fd50:near
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858cc8:byte
public _ZN13CMonsterTruck20SetupSuspensionLinesEv
public loc_6c8006
public loc_6c802f
public loc_6c8032
public loc_6c8060
public loc_6c8089
public loc_6c80d2
public loc_6c80dc
public loc_6c80e4
public loc_6c8180
public loc_6c81c8
public loc_6c81ca
public loc_6c8239
public loc_6c824a
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck20SetupSuspensionLinesEv:
sub esp, 028h
push ebx
push ebp
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
push edi
fld dword ptr [eax + 040h]
mov edi, dword ptr [ecx + 02Ch]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 018h], eax
xor ebp, ebp
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esi + 0998h]
mov eax, dword ptr [edi + 010h]
cmp eax, ebp
jne short loc_6c8006
mov al, byte ptr [edi + 7]
or al, 1
push ebp
push 090h
mov byte ptr [edi + 7], al
mov byte ptr [edi + 6], 4
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
jmp short loc_6c802f
loc_6c8006:
mov cl, byte ptr [edi + 7]
mov bl, 1
db 084h,0CBh ; test bl, cl
jne short loc_6c8032
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
mov al, byte ptr [edi + 7]
or al, bl
push ebp
push 090h
mov byte ptr [edi + 7], al
mov byte ptr [edi + 6], 4
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 0Ch
loc_6c802f:
mov dword ptr [edi + 010h], eax
loc_6c8032:
lea eax, [esi + 0888h]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 010h], ebp
xor ebx, ebx
mov dword ptr [esp + 014h], eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6c8060:
push 0
lea ecx, [esp + 030h]
push ecx
mov ecx, dword ptr [esp + 020h]
push ebx
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
cmp word ptr [esp + 010h], 2
mov dword ptr [esp + 020h], 0BF800000h
jl short loc_6c8089
mov dword ptr [esp + 020h], 03F800000h
loc_6c8089:
fld dword ptr [esi + 0998h]
push 0FFh
fmul dword ptr ds:[unk_858cc8]
push 0Dh
push 03Ch
push ecx
mov ecx, dword ptr [esi + 0998h]
fstp dword ptr [esp]
lea edx, [esp + 030h]
push edx
lea eax, [esp + 040h]
push eax
push ecx
mov ecx, dword ptr [edi + 010h]
add ecx, ebp
call near ptr sub_40fd50
mov eax, ebx
dec eax
je short loc_6c80dc
dec eax
je short loc_6c80d2
dec eax
jne short loc_6c80e4
mov edx, dword ptr [edi + 010h]
mov byte ptr [edx + ebp*1 + 011h], 010h
jmp short loc_6c80e4
loc_6c80d2:
mov eax, dword ptr [edi + 010h]
mov byte ptr [eax + ebp*1 + 011h], 0Eh
jmp short loc_6c80e4
loc_6c80dc:
mov ecx, dword ptr [edi + 010h]
mov byte ptr [ecx + ebp*1 + 011h], 0Fh
loc_6c80e4:
mov edx, dword ptr [esi + 0384h]
fld dword ptr [esp + 034h]
fadd dword ptr [edx + 0B8h]
mov eax, dword ptr [esp + 014h]
add eax, 4
add ebp, 024h
fstp dword ptr [eax - 014h]
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esp + 034h]
mov dword ptr [esp + 014h], eax
fadd dword ptr [ecx + 0BCh]
mov ecx, dword ptr [esp + 010h]
inc ecx
inc ebx
cmp cx, 4
fstp dword ptr [eax - 4]
mov dword ptr [esp + 010h], ecx
jl near ptr loc_6c8060
mov edx, dword ptr [esi + 0384h]
fld dword ptr [edx + 0ACh]
lea eax, [esi + 07D4h]
fmul dword ptr ds:[unk_858b90]
mov ecx, 4
fdivr dword ptr ds:[fOne]
fsubr dword ptr ds:[fOne]
fld dword ptr [esi + 0878h]
fsub dword ptr [esi + 0888h]
fmulp st(1), st(0)
fld dword ptr [esi + 0998h]
fsub dword ptr [esi + 0878h]
faddp st(1), st(0)
fst dword ptr [esi + 0898h]
fstp dword ptr [esi + 089Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c8180:
mov edx, dword ptr [esp + 018h]
fld dword ptr [edx + 040h]
add eax, 4
dec ecx
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [esi + 0898h]
mov dword ptr [eax - 4], 03F800000h
fstp dword ptr [eax + 060h]
jne short loc_6c8180
fld dword ptr [esi + 0898h]
mov ecx, dword ptr [esp + 01Ch]
fsub dword ptr [esi + 0998h]
pop edi
pop esi
pop ebp
fld st(0)
pop ebx
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_6c81c8
fstp dword ptr [ecx + 8]
jmp short loc_6c81ca
loc_6c81c8:
fstp st(0)
loc_6c81ca:
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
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
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 0Ch]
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
fld st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6c8239
fstp st(0)
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 0Ch]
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
loc_6c8239:
fcom dword ptr [ecx + 024h]
fnstsw ax
test ah, 041h
jne short loc_6c824a
fstp dword ptr [ecx + 024h]
add esp, 028h
ret
loc_6c824a:
fstp st(0)
add esp, 028h
ret
.text ends
end
