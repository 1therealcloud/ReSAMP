.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern fOne:byte
extern unk_858c48:byte
public sub_6f32e0
public loc_6f3306
public loc_6f330e
public loc_6f3390
public loc_6f33c8
public loc_6f33cb
public loc_6f3407
public loc_6f340a
public loc_6f3426
public loc_6f343a
public loc_6f3446
public loc_6f3449
public loc_6f3484
public loc_6f3487
public loc_6f34a8
public loc_6f34aa
public loc_6f34b8
.text segment byte public use32 'CODE'
sub_6f32e0:
mov eax, dword ptr [esp + 4]
sub esp, 038h
push ebx
push ebp
push esi
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
mov ebp, ecx
je short loc_6f3306
mov ecx, eax
mov edx, dword ptr [ecx + 024h]
mov dword ptr [esp + 010h], edx
jmp short loc_6f330e
loc_6f3306:
mov dword ptr [esp + 010h], 040000000h
loc_6f330e:
movsx eax, word ptr [ebp + 4]
movsx ecx, word ptr [ebp + 6]
movsx edx, word ptr [ebp + 8]
mov dword ptr [esp + 014h], eax
push 0
push 0
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
push 1
push 1
fmul dword ptr ds:[unk_858c48]
push 0
lea eax, [esp + 03Ch]
fstp dword ptr [esp + 030h]
push eax
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 028h]
push 8
fmul dword ptr ds:[unk_858c48]
lea ecx, [esp + 02Ch]
push ecx
fstp dword ptr [esp + 040h]
fild dword ptr [esp + 034h]
push 1
push edx
lea eax, [esp + 044h]
fmul dword ptr ds:[unk_858c48]
push eax
fstp dword ptr [esp + 050h]
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
movsx eax, word ptr [esp + 03Ch]
add esp, 02Ch
xor ebx, ebx
test eax, eax
jle near ptr loc_6f34b8
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 014h], ecx
loc_6f3390:
mov ecx, dword ptr [esp + ebx*4 + 028h]
movsx edx, word ptr [ecx + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edi, dword ptr [eax + 014h]
mov eax, dword ptr [esp + 014h]
test eax, eax
je near ptr loc_6f343a
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6f33c8
add eax, 030h
jmp short loc_6f33cb
loc_6f33c8:
lea eax, [ecx + 4]
loc_6f33cb:
movsx esi, word ptr [ebp + 8]
mov dword ptr [esp + 018h], esi
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fld st(0)
fadd dword ptr [edx + 8]
fld dword ptr [eax + 8]
fadd dword ptr [edi + 014h]
fadd dword ptr ds:[fOne]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6f34a8
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6f3407
add eax, 030h
jmp short loc_6f340a
loc_6f3407:
lea eax, [ecx + 4]
loc_6f340a:
fadd dword ptr [edx + 014h]
fld dword ptr [eax + 8]
fadd dword ptr [edi + 8]
fsub dword ptr ds:[fOne]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_6f34aa
loc_6f3426:
mov al, byte ptr [ebp + 0Dh]
pop edi
or al, 1
pop esi
mov byte ptr [ebp + 0Dh], al
pop ebp
mov al, 1
pop ebx
add esp, 038h
ret 4
loc_6f343a:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6f3446
add eax, 030h
jmp short loc_6f3449
loc_6f3446:
lea eax, [ecx + 4]
loc_6f3449:
movsx edx, word ptr [ebp + 8]
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fld dword ptr ds:[fOne]
fsubr st(0), st(1)
fld dword ptr [eax + 8]
fadd dword ptr [edi + 014h]
fadd dword ptr ds:[fOne]
fcompp
fnstsw ax
test ah, 041h
jne short loc_6f34a8
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6f3484
add eax, 030h
jmp short loc_6f3487
loc_6f3484:
lea eax, [ecx + 4]
loc_6f3487:
fld dword ptr ds:[fOne]
fadd st(0), st(1)
fld dword ptr [eax + 8]
fadd dword ptr [edi + 8]
fsub dword ptr ds:[fOne]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_6f3426
jmp short loc_6f34aa
loc_6f34a8:
fstp st(0)
loc_6f34aa:
movsx eax, word ptr [esp + 010h]
inc ebx
cmp ebx, eax
jl near ptr loc_6f3390
loc_6f34b8:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 038h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
