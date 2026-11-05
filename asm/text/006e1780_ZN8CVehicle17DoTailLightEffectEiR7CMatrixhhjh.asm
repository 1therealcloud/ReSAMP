.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CVector15NormaliseAndMagEv:near
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858bf4:byte
extern unk_858cc4:byte
extern unk_862d6c:byte
extern unk_863218:byte
extern unk_8d3688:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f081:byte
extern unk_b6f118:byte
extern unk_b6f1a8:byte
public _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
public loc_6e179b
public loc_6e17b5
public loc_6e1820
public loc_6e1842
public loc_6e1854
public loc_6e1916
public loc_6e1974
public loc_6e1982
public loc_6e19c8
public loc_6e19e4
public loc_6e19e6
public loc_6e1a48
.text segment byte public use32 'CODE'
_ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh:
sub esp, 028h
push esi
mov esi, ecx
mov ax, word ptr [esi + 022h]
cmp ax, 01B7h
mov byte ptr [esp + 7], 0
je short loc_6e179b
cmp ax, 01DBh
jne short loc_6e17b5
loc_6e179b:
push 6
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
test eax, eax
je short loc_6e17b5
xor al, al
pop esi
add esp, 028h
ret 018h
loc_6e17b5:
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 05Ch]
push ebx
mov ebx, dword ptr [esp + 034h]
cmp ebx, 1
lea ecx, [ebx + ebx*2]
lea eax, [edx + ecx*8 + 0Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
push edi
mov edi, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], edi
jne short loc_6e1820
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e1820
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e1820
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6e1a48
loc_6e1820:
mov al, byte ptr [esp + 040h]
test al, al
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], edi
jne short loc_6e1842
fld dword ptr [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
loc_6e1842:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
push ebp
lea ebp, [eax + 030h]
jne short loc_6e1854
mov ebp, offset unk_b6f02c
loc_6e1854:
mov edi, dword ptr [esp + 040h]
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 018h]
push edi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [ebp + 8]
fsub dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [ebp + 4]
lea ecx, [esp + 020h]
fsub dword ptr [eax + 4]
fld dword ptr [ebp]
fsub dword ptr [eax]
fstp dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
call near ptr _ZN7CVector15NormaliseAndMagEv
fstp dword ptr [esp + 040h]
movzx eax, byte ptr [esp + 044h]
fld dword ptr [edi + 010h]
mov ecx, esi
fchs
add ecx, eax
fld dword ptr [edi + 014h]
mov al, byte ptr [esp + 048h]
test al, al
fchs
fld dword ptr [edi + 018h]
fchs
fmul dword ptr [esp + 028h]
lea edi, [ecx + ebx*2 + 8]
fxch st(1)
pop ebp
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fstp dword ptr [esp + 038h]
jne near ptr loc_6e1a48
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e1a48
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
cmp word ptr [edx + unk_b6f1a8], 010h
jne short loc_6e1916
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_6e1a48
loc_6e1916:
fld dword ptr [esp + 038h]
mov eax, dword ptr [esi + 0594h]
cmp eax, 6
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858cc4]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_862d6c]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_8d3688]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 040h]
jne short loc_6e1982
cmp word ptr [esi + 022h], 01C1h
je short loc_6e1982
fmul dword ptr ds:[unk_858b3c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6e1974
fstp st(0)
fld dword ptr ds:[fOne]
loc_6e1974:
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 040h]
loc_6e1982:
fld dword ptr [esp + 038h]
xor ecx, ecx
fsqrt
fstp dword ptr [esp + 038h]
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6e19c8
test byte ptr [esi + 0428h], 020h
jne short loc_6e19c8
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_6e19c8
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov ecx, eax
mov byte ptr [esp + 0Fh], 1
jmp short loc_6e19e6
loc_6e19c8:
mov al, byte ptr [esp + 04Ch]
test al, al
je short loc_6e19e4
fmul dword ptr ds:[unk_863218]
call near ptr __ftol2
mov ecx, eax
mov byte ptr [esp + 0Fh], 1
jmp short loc_6e19e6
loc_6e19e4:
fstp st(0)
loc_6e19e6:
mov eax, dword ptr [esp + 038h]
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 0
push 041700000h
push 0
mov edx, dword ptr [esp + 050h]
push 03F000000h
push 0
push eax
push 0
push 0
push 1
push 0
push 1
push ecx
fstp dword ptr [esp]
push edx
lea eax, [esp + 060h]
push eax
push 080h
push 0
push 0
push ecx
push esi
push edi
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
mov al, byte ptr [esp + 063h]
add esp, 054h
test al, al
je short loc_6e1a48
pop edi
pop ebx
mov al, 1
pop esi
add esp, 028h
ret 018h
loc_6e1a48:
pop edi
pop ebx
xor al, al
pop esi
add esp, 028h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
