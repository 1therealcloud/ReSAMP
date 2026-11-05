.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public sub_5650e0
public loc_565100
public loc_565126
public loc_565150
public loc_56516d
public loc_565187
public loc_5651a1
public loc_5651bb
public loc_5651e7
public loc_5651ea
public loc_5651f5
.text segment byte public use32 'CODE'
sub_5650e0:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
je near ptr loc_5651f5
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
mov edi, dword ptr [esp + 018h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_565100:
mov edx, dword ptr [ebx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [edx + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je near ptr loc_5651ea
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
mov word ptr [edx + 02Ch], ax
lea eax, [ecx + 030h]
jne short loc_565126
lea eax, [edx + 4]
loc_565126:
movsx esi, word ptr [edx + 022h]
fld dword ptr [eax]
mov esi, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, dword ptr [esi + 014h]
fadd dword ptr [esi + 024h]
fcomp dword ptr [edi]
fnstsw ax
test ah, 1
jne near ptr loc_5651ea
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565150
lea eax, [edx + 4]
loc_565150:
fld dword ptr [eax]
fsub dword ptr [esi + 024h]
fcomp dword ptr [ebp]
fnstsw ax
test ah, 041h
jp near ptr loc_5651ea
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_56516d
lea eax, [edx + 4]
loc_56516d:
fld dword ptr [eax + 4]
fadd dword ptr [esi + 024h]
fcomp dword ptr [edi + 4]
fnstsw ax
test ah, 1
jne short loc_5651ea
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565187
lea eax, [edx + 4]
loc_565187:
fld dword ptr [eax + 4]
fsub dword ptr [esi + 024h]
fcomp dword ptr [ebp + 4]
fnstsw ax
test ah, 041h
jp short loc_5651ea
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5651a1
lea eax, [edx + 4]
loc_5651a1:
fld dword ptr [eax + 8]
fadd dword ptr [esi + 024h]
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 1
jne short loc_5651ea
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5651bb
lea eax, [edx + 4]
loc_5651bb:
fld dword ptr [eax + 8]
fsub dword ptr [esi + 024h]
fcomp dword ptr [ebp + 8]
fnstsw ax
test ah, 041h
jp short loc_5651ea
mov ecx, dword ptr [esp + 020h]
mov ax, word ptr [ecx]
cmp ax, word ptr [esp + 024h]
jge short loc_5651ea
mov esi, dword ptr [esp + 028h]
test esi, esi
je short loc_5651e7
movsx eax, ax
mov dword ptr [esi + eax*4], edx
loc_5651e7:
inc word ptr [ecx]
loc_5651ea:
test ebx, ebx
jne near ptr loc_565100
pop edi
pop esi
pop ebp
loc_5651f5:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
