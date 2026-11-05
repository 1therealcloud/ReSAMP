.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CShadows19CastShadowEntityXYZEP7CEntityP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh:near
public _ZN8CShadows28CastRealTimeShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh
public loc_70a803
public loc_70a810
public loc_70a859
public loc_70a8be
public loc_70a8ec
public loc_70a93f
public loc_70a94f
.text segment byte public use32 'CODE'
_ZN8CShadows28CastRealTimeShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
sub esp, 010h
test eax, eax
je near ptr loc_70a94f
push ebx
mov ebx, dword ptr [esp + 05Ch]
push ebp
mov ebp, dword ptr [esp + 064h]
push esi
push edi
mov edi, dword ptr [esp + 038h]
jmp short loc_70a810
loc_70a803:
mov eax, dword ptr [esp + 024h]
jmp short loc_70a810
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_70a810:
mov esi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov dword ptr [esp + 024h], ecx
je near ptr loc_70a93f
mov word ptr [esi + 02Ch], ax
test byte ptr [esi + 01Ch], 1
je near ptr loc_70a93f
test byte ptr [esi + 01Eh], 1
jne near ptr loc_70a93f
mov al, byte ptr [esi + 02Fh]
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx edx, al
cmp edx, ecx
je short loc_70a859
cmp al, 0Dh
jne near ptr loc_70a93f
loc_70a859:
mov eax, dword ptr [esi]
lea ecx, [esp + 010h]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_70a93f
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_70a93f
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_70a93f
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_70a93f
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_70a8be
lea eax, [esi + 4]
loc_70a8be:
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
jne short loc_70a93f
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_70a8ec
lea eax, [esi + 4]
loc_70a8ec:
fld dword ptr [edx + 8]
fadd dword ptr [eax + 8]
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 5
jp short loc_70a93f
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
push eax
push ecx
push edi
push esi
call near ptr _ZN8CShadows19CastShadowEntityXYZEP7CEntityP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh
add esp, 03Ch
loc_70a93f:
mov eax, dword ptr [esp + 024h]
test eax, eax
jne near ptr loc_70a803
pop edi
pop esi
pop ebp
pop ebx
loc_70a94f:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
