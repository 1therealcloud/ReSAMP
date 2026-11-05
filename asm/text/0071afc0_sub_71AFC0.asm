.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public _sub_71AFC0
public loc_71afd4
public loc_71afd8
public loc_71b020
public loc_71b044
public loc_71b051
public loc_71b05e
public loc_71b0ac
public loc_71b0b1
public loc_71b0b6
public loc_71b0bb
public loc_71b0bd
public loc_71b0cd
.text segment byte public use32 'CODE'
_sub_71AFC0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
test eax, eax
je near ptr loc_71b0cd
push ebx
push ebp
push esi
push edi
jmp short loc_71afd8
loc_71afd4:
mov eax, dword ptr [esp + 014h]
loc_71afd8:
mov esi, dword ptr [eax]
mov dl, byte ptr [esi + 036h]
mov ecx, dword ptr [eax + 4]
and dl, 7
cmp dl, 4
mov dword ptr [esp + 014h], ecx
jne near ptr loc_71b0bd
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test eax, eax
je near ptr loc_71b0bd
mov ax, word ptr [eax + 012h]
and ax, 07800h
cmp ax, 02000h
je short loc_71b020
cmp ax, 02800h
jne near ptr loc_71b0bd
loc_71b020:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
je near ptr loc_71b0bd
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebp, [eax + 030h]
jne short loc_71b0ac
lea ebp, [esi + 4]
lea ebx, [esi + 4]
loc_71b044:
test eax, eax
lea edi, [eax + 030h]
jne short loc_71b0b1
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_71b051:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_71b0b6
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_71b05e:
fld dword ptr [esp + 028h]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 028h]
fsub dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 018h]
fmulp st(1), st(0)
fld dword ptr [esp + 024h]
fsub dword ptr [edx + 4]
fld dword ptr [esp + 024h]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fsub dword ptr [ebp]
fld dword ptr [esp + 020h]
fsub dword ptr [ebx]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fld st(0)
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_71b0bb
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [ecx]
mov dword ptr [eax], esi
jmp short loc_71b0bd
loc_71b0ac:
lea ebx, [eax + 030h]
jmp short loc_71b044
loc_71b0b1:
lea edx, [eax + 030h]
jmp short loc_71b051
loc_71b0b6:
add eax, 030h
jmp short loc_71b05e
loc_71b0bb:
fstp st(0)
loc_71b0bd:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne near ptr loc_71afd4
pop edi
pop esi
pop ebp
pop ebx
loc_71b0cd:
ret
db 090h,090h
.text ends
end
