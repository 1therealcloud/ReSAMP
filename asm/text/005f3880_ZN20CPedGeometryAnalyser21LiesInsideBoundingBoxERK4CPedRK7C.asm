.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fZero:byte
extern sub_5f1670:near
extern sub_5f1fa0:near
public _ZN20CPedGeometryAnalyser21LiesInsideBoundingBoxERK4CPedRK7CVectorR7CEntity
public loc_5f3893
public loc_5f3896
public loc_5f38f4
public loc_5f38f7
public loc_5f3930
public loc_5f395e
public loc_5f3965
.text segment byte public use32 'CODE'
_ZN20CPedGeometryAnalyser21LiesInsideBoundingBoxERK4CPedRK7CVectorR7CEntity:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + 014h]
sub esp, 074h
test eax, eax
je short loc_5f3893
add eax, 030h
jmp short loc_5f3896
loc_5f3893:
lea eax, [ecx + 4]
loc_5f3896:
push esi
mov esi, dword ptr [esp + 080h]
fld dword ptr [esi]
fsub dword ptr [eax]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [esi + 8]
fsub dword ptr [eax + 8]
movsx eax, word ptr [ecx + 022h]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_5f395e
mov edx, dword ptr [esp + 07Ch]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_5f38f4
add eax, 030h
jmp short loc_5f38f7
loc_5f38f4:
lea eax, [edx + 4]
loc_5f38f7:
mov edx, dword ptr [eax + 8]
push edi
lea eax, [esp + 01Ch]
push eax
push ecx
mov edi, edx
push edi
mov dword ptr [esp + 014h], edx
call near ptr sub_5f1fa0
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 05Ch]
push edx
lea eax, [esp + 030h]
push eax
push edi
call near ptr sub_5f1670
add esp, 01Ch
xor edx, edx
lea ecx, [esp + 050h]
pop edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f3930:
fld dword ptr [ecx - 4]
fmul dword ptr [esi]
fld dword ptr [ecx + 4]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + edx*4 + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_5f3965
inc edx
add ecx, 0Ch
cmp edx, 4
jl short loc_5f3930
loc_5f395e:
xor al, al
pop esi
add esp, 074h
ret
loc_5f3965:
mov al, 1
pop esi
add esp, 074h
ret
db 090h,090h,090h,090h
.text ends
end
