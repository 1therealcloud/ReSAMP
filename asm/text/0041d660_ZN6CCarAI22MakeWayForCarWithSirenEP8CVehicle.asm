.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858a10:byte
extern unk_858b1c:byte
extern unk_858c80:byte
extern unk_858c98:byte
extern unk_858cac:byte
extern unk_858cb0:byte
extern unk_858cb4:byte
public _ZN6CCarAI22MakeWayForCarWithSirenEP8CVehicle
public loc_41d6cf
public loc_41d6d7
public loc_41d711
public loc_41d729
public loc_41d75c
public loc_41d79c
public loc_41d7a9
public loc_41d7c6
public loc_41d7d0
public loc_41d7da
public loc_41d7e1
public loc_41d7eb
public loc_41d7f1
public loc_41d80c
public loc_41d816
public loc_41d828
public loc_41d832
public loc_41d942
public loc_41d978
public loc_41d97f
public loc_41d9a3
public loc_41d9b3
public loc_41d9c3
public loc_41d9d5
public loc_41da19
public loc_41da28
.text segment byte public use32 'CODE'
_ZN6CCarAI22MakeWayForCarWithSirenEP8CVehicle:
sub esp, 024h
push ebp
mov ebp, dword ptr [esp + 02Ch]
fld dword ptr [ebp + 048h]
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
fld dword ptr [ebp + 044h]
mov ecx, dword ptr [edx + 8]
fld st(0)
mov dword ptr [esp + 01Ch], edx
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jnp near ptr loc_41da28
test ecx, ecx
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 0Ch]
fld st(0)
fmul dword ptr [ebp + 044h]
fstp dword ptr [esp + 014h]
fmul dword ptr [ebp + 048h]
fstp dword ptr [esp + 010h]
je near ptr loc_41da28
push ebx
push esi
mov eax, ecx
push edi
imul eax, eax, 0A18h
jmp short loc_41d6d7
loc_41d6cf:
mov eax, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
loc_41d6d7:
mov esi, dword ptr [edx + 4]
mov bl, byte ptr [ecx + esi*1 - 1]
dec ecx
sub eax, 0A18h
test bl, bl
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 02Ch], eax
js near ptr loc_41da19
mov ecx, dword ptr [edx]
add ecx, eax
je near ptr loc_41da19
mov eax, dword ptr [ecx + 0590h]
test eax, eax
je short loc_41d711
cmp eax, 9
jne near ptr loc_41da19
loc_41d711:
mov bl, byte ptr [ecx + 036h]
mov al, bl
shr al, 3
cmp al, 2
mov byte ptr [esp + 038h], al
je short loc_41d729
cmp al, 3
jne near ptr loc_41da19
loc_41d729:
cmp byte ptr [ecx + 04A4h], 1
jne near ptr loc_41da19
mov dl, byte ptr [ecx + 0428h]
test dl, 1
jne near ptr loc_41da19
mov eax, dword ptr [ecx + 0460h]
test eax, eax
je short loc_41d75c
cmp byte ptr [eax + 0484h], 1
jne near ptr loc_41da19
loc_41d75c:
cmp ecx, ebp
je near ptr loc_41da19
test dl, 6
jne near ptr loc_41da19
test byte ptr [ecx + 042Eh], 8
jne near ptr loc_41da19
movsx eax, word ptr [ecx + 022h]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp byte ptr [edx + 04Dh], 5
je near ptr loc_41da19
mov edi, dword ptr [ebp + 014h]
test edi, edi
lea esi, [edi + 030h]
jne short loc_41d79c
lea esi, [ebp + 4]
loc_41d79c:
mov edx, dword ptr [ecx + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_41d7a9
lea eax, [ecx + 4]
loc_41d7a9:
fld dword ptr [esi + 8]
lea esi, [edi + 030h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41d7da
test edi, edi
jne short loc_41d7c6
lea esi, [ebp + 4]
loc_41d7c6:
test edx, edx
lea eax, [edx + 030h]
jne short loc_41d7d0
lea eax, [ecx + 4]
loc_41d7d0:
fld dword ptr [esi + 8]
fsub dword ptr [eax + 8]
fchs
jmp short loc_41d7f1
loc_41d7da:
test edi, edi
jne short loc_41d7e1
lea esi, [ebp + 4]
loc_41d7e1:
test edx, edx
lea eax, [edx + 030h]
jne short loc_41d7eb
lea eax, [ecx + 4]
loc_41d7eb:
fld dword ptr [esi + 8]
fsub dword ptr [eax + 8]
loc_41d7f1:
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp near ptr loc_41da19
test edx, edx
lea esi, [edx + 030h]
jne short loc_41d80c
lea esi, [ecx + 4]
loc_41d80c:
test edi, edi
lea eax, [edi + 030h]
jne short loc_41d816
lea eax, [ebp + 4]
loc_41d816:
test edx, edx
fld dword ptr [esi]
fsub dword ptr [eax]
lea esi, [edx + 030h]
fstp dword ptr [esp + 010h]
jne short loc_41d828
lea esi, [ecx + 4]
loc_41d828:
test edi, edi
lea eax, [edi + 030h]
jne short loc_41d832
lea eax, [ebp + 4]
loc_41d832:
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fst dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cb4]
fadd dword ptr ds:[unk_858a10]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne near ptr loc_41da19
fld dword ptr [ecx + 044h]
fld dword ptr [ecx + 048h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne near ptr loc_41da19
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fdiv dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 041h
jne near ptr loc_41d9d5
fld dword ptr [esp + 01Ch]
fmul dword ptr [edx + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [edx + 010h]
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
je short loc_41d942
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858cac]
fnstsw ax
test ah, 5
jnp short loc_41d942
fld dword ptr [esp + 010h]
fmul dword ptr [ecx + 044h]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 048h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_41da19
mov al, byte ptr [ecx + 03BBh]
cmp al, 1
je near ptr loc_41da19
cmp al, 018h
je near ptr loc_41da19
mov byte ptr [ecx + 03BBh], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0FA0h
mov dword ptr [ecx + 03BCh], eax
jmp near ptr loc_41da19
loc_41d942:
mov al, byte ptr [ecx + 03BBh]
cmp al, 014h
je short loc_41d9c3
cmp al, 015h
je short loc_41d9c3
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_41d978
mov byte ptr [ecx + 03BBh], 014h
jmp short loc_41d97f
loc_41d978:
mov byte ptr [ecx + 03BBh], 015h
loc_41d97f:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41d9a3
cmp byte ptr [ecx + 03BBh], 014h
sete dl
add dl, 014h
mov byte ptr [ecx + 03BBh], dl
loc_41d9a3:
cmp byte ptr [ecx + 03BBh], 015h
jne short loc_41d9b3
mov byte ptr [ecx + 03BBh], 1
loc_41d9b3:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 09C4h
mov dword ptr [ecx + 03BCh], eax
loc_41d9c3:
cmp byte ptr [esp + 038h], 0Ch
je short loc_41da19
and bl, 7
or bl, 018h
mov byte ptr [ecx + 036h], bl
jmp short loc_41da19
loc_41d9d5:
fld dword ptr [esp + 010h]
fmul dword ptr [ecx + 044h]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 048h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41da19
mov al, byte ptr [ecx + 03BBh]
cmp al, 1
je short loc_41da19
cmp al, 018h
je short loc_41da19
mov byte ptr [ecx + 03BBh], 1
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 07D0h
mov dword ptr [ecx + 03BCh], edx
loc_41da19:
mov ecx, dword ptr [esp + 030h]
test ecx, ecx
jne near ptr loc_41d6cf
pop edi
pop esi
pop ebx
loc_41da28:
pop ebp
add esp, 024h
ret
db 090h,090h,090h
.text ends
end
