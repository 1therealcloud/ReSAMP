.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern dummy_404350:near
extern fZero:byte
extern sub_5f1670:near
extern sub_5f1fa0:near
extern unk_858b3c:byte
extern unk_858b8c:byte
extern vector_constructor_403D60:near
public sub_5f3970
public loc_5f3988
public loc_5f398b
public loc_5f3a35
public loc_5f3a38
public loc_5f3a70
public loc_5f3aaa
.text segment byte public use32 'CODE'
sub_5f3970:
sub esp, 078h
push esi
mov esi, dword ptr [esp + 080h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
je short loc_5f3988
add eax, 030h
jmp short loc_5f398b
loc_5f3988:
lea eax, [esi + 4]
loc_5f398b:
mov edi, dword ptr [esp + 088h]
fld dword ptr [eax]
fsub dword ptr [edi]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fabs
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
je near ptr loc_5f3aaa
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 024h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fld st(1)
fmul st(0), st(2)
fld dword ptr [esp + 08Ch]
fmul dword ptr [esp + 08Ch]
faddp st(1), st(0)
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jnp near ptr loc_5f3aaa
push offset dummy_404350
push 4
push 0Ch
lea eax, [esp + 02Ch]
push eax
call near ptr vector_constructor_403D60
fld dword ptr [esp + 08Ch]
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 0Ch]
je short loc_5f3a35
add eax, 030h
jmp short loc_5f3a38
loc_5f3a35:
lea eax, [esi + 4]
loc_5f3a38:
mov ecx, dword ptr [eax + 8]
lea edx, [esp + 050h]
push edx
push esi
mov esi, ecx
push esi
mov dword ptr [esp + 014h], ecx
call near ptr sub_5f1fa0
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 064h]
push edx
push esi
call near ptr sub_5f1670
add esp, 01Ch
xor edx, edx
lea ecx, [esp + 024h]
jmp short loc_5f3a70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f3a70:
fld dword ptr [ecx - 4]
fmul dword ptr [edi]
fld dword ptr [ecx + 4]
fmul dword ptr [edi + 8]
faddp st(1), st(0)
fld dword ptr [edi + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + edx*4 + 010h]
fadd dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_5f3aaa
inc edx
add ecx, 0Ch
cmp edx, 4
jl short loc_5f3a70
pop edi
mov al, 1
pop esi
add esp, 078h
ret
loc_5f3aaa:
pop edi
xor al, al
pop esi
add esp, 078h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
