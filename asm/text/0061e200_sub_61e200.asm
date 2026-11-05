.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK4CPed7IsAliveEv:near
extern fZero:byte
extern unk_858ce8:byte
extern unk_8d2e68:byte
extern unk_8d2e6c:byte
public sub_61e200
public loc_61e233
public loc_61e248
public loc_61e251
public loc_61e266
public loc_61e292
public loc_61e2ae
public loc_61e2f2
public loc_61e2ff
public loc_61e30c
public loc_61e34c
public loc_61e356
public loc_61e387
public loc_61e391
public loc_61e3c4
public loc_61e3c8
public loc_61e3d4
public loc_61e3de
.text segment byte public use32 'CODE'
sub_61e200:
sub esp, 010h
mov eax, dword ptr [esp + 018h]
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
push esi
mov esi, dword ptr [ebx + 047Ch]
push edi
xor edi, edi
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 010h], esi
je short loc_61e233
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_61e233
mov edi, eax
mov ebp, 0Fh
loc_61e233:
mov ecx, esi
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_61e248
cmp byte ptr [eax + 010h], 5
je near ptr loc_61e3d4
loc_61e248:
cmp ebp, 010h
jge near ptr loc_61e3d4
loc_61e251:
test edi, edi
jne short loc_61e266
mov eax, dword ptr [esi + ebp*4 + 0130h]
test eax, eax
je near ptr loc_61e3c8
mov edi, eax
loc_61e266:
push 0
push 5
lea edx, [esp + 01Ch]
push edx
mov ecx, edi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_61e3c8
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_61e292
lea eax, [ebx + 4]
loc_61e292:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
jne near ptr loc_61e3c8
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_61e2ae
lea eax, [ebx + 4]
loc_61e2ae:
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_858ce8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_61e3c8
test dword ptr [edi + 0474h], 0100000h
je short loc_61e2f2
mov eax, dword ptr [ebx + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0CDh
jne near ptr loc_61e3c8
loc_61e2f2:
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_61e2ff
lea edx, [ebx + 4]
loc_61e2ff:
mov esi, dword ptr [edi + 014h]
test esi, esi
lea eax, [esi + 030h]
jne short loc_61e30c
lea eax, [edi + 4]
loc_61e30c:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fmul dword ptr [ecx + 018h]
fxch st(1)
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_61e3c4
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_61e34c
lea edx, [ebx + 4]
loc_61e34c:
test esi, esi
lea eax, [esi + 030h]
jne short loc_61e356
lea eax, [edi + 4]
loc_61e356:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_8d2e68]
fnstsw ax
test ah, 5
jp short loc_61e3c4
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_61e387
lea edx, [ebx + 4]
loc_61e387:
test esi, esi
lea eax, [esi + 030h]
jne short loc_61e391
lea eax, [edi + 4]
loc_61e391:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fmul dword ptr [ecx + 8]
fxch st(1)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [ecx]
faddp st(1), st(0)
fabs
fdiv dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_8d2e6c]
fnstsw ax
test ah, 5
jnp short loc_61e3de
loc_61e3c4:
mov esi, dword ptr [esp + 010h]
loc_61e3c8:
xor edi, edi
inc ebp
cmp ebp, 010h
jl near ptr loc_61e251
loc_61e3d4:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret
loc_61e3de:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
