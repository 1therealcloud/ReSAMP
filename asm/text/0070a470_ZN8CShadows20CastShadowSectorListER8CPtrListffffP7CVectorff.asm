.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CShadows18CastShadowEntityXYEP7CEntityffffP7CVectorffffshhhffPP10CPolyBunchPhi:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern unk_872724:byte
public _ZN8CShadows20CastShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi
public loc_70a493
public loc_70a4a0
public loc_70a4e9
public loc_70a503
public loc_70a57f
public loc_70a5ad
public loc_70a614
public loc_70a624
.text segment byte public use32 'CODE'
_ZN8CShadows20CastShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
sub esp, 010h
test eax, eax
je near ptr loc_70a624
push ebx
mov ebx, dword ptr [esp + 05Ch]
push ebp
mov ebp, dword ptr [esp + 064h]
push esi
push edi
mov edi, dword ptr [esp + 038h]
jmp short loc_70a4a0
loc_70a493:
mov eax, dword ptr [esp + 024h]
jmp short loc_70a4a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_70a4a0:
mov esi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov dword ptr [esp + 024h], ecx
je near ptr loc_70a614
mov word ptr [esi + 02Ch], ax
test byte ptr [esi + 01Ch], 1
je near ptr loc_70a614
test byte ptr [esi + 01Eh], 1
jne near ptr loc_70a614
mov al, byte ptr [esi + 02Fh]
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx edx, al
cmp edx, ecx
je short loc_70a4e9
cmp al, 0Dh
jne near ptr loc_70a614
loc_70a4e9:
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_70a503
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70a503:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_872724]
fnstsw ax
test ah, 041h
jne near ptr loc_70a614
mov edx, dword ptr [esi]
lea eax, [esp + 010h]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_70a614
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_70a614
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_70a614
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_70a614
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_70a57f
lea eax, [esi + 4]
loc_70a57f:
movsx edx, word ptr [esi + 022h]
fld dword ptr [edi + 8]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 05Ch]
mov edx, dword ptr [edx + 014h]
fld dword ptr [edx + 014h]
fadd dword ptr [eax + 8]
fcompp
fnstsw ax
test ah, 041h
jne short loc_70a614
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_70a5ad
lea eax, [esi + 4]
loc_70a5ad:
fld dword ptr [edx + 8]
fadd dword ptr [eax + 8]
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 5
jp short loc_70a614
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 060h]
mov edx, dword ptr [esp + 05Ch]
push ebp
push ebx
push eax
mov eax, dword ptr [esp + 064h]
push ecx
mov ecx, dword ptr [esp + 064h]
push edx
mov edx, dword ptr [esp + 064h]
push eax
mov eax, dword ptr [esp + 064h]
push ecx
mov ecx, dword ptr [esp + 064h]
push edx
mov edx, dword ptr [esp + 064h]
push eax
mov eax, dword ptr [esp + 064h]
push ecx
mov ecx, dword ptr [esp + 064h]
push edx
mov edx, dword ptr [esp + 060h]
push eax
mov eax, dword ptr [esp + 060h]
push ecx
mov ecx, dword ptr [esp + 060h]
push edi
push edx
mov edx, dword ptr [esp + 064h]
push eax
push ecx
push edx
push esi
call near ptr _ZN8CShadows18CastShadowEntityXYEP7CEntityffffP7CVectorffffshhhffPP10CPolyBunchPhi
add esp, 04Ch
loc_70a614:
mov eax, dword ptr [esp + 024h]
test eax, eax
jne near ptr loc_70a493
pop edi
pop esi
pop ebp
pop ebx
loc_70a624:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
