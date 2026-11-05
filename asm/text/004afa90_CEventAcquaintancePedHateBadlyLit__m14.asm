.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK21CEventAcquaintancePed10AffectsPedEP4CPed:near
extern dummy_4B8CA0:near
extern fOne:byte
public CEventAcquaintancePedHateBadlyLit__m14
public loc_4afb21
public loc_4afb28
public loc_4afb2e
.text segment byte public use32 'CODE'
CEventAcquaintancePedHateBadlyLit__m14:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
mov edi, ecx
call near ptr _ZNK21CEventAcquaintancePed10AffectsPedEP4CPed
test al, al
je near ptr loc_4afb2e
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
mov esi, eax
test esi, esi
je short loc_4afb21
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 03Fh
jne short loc_4afb21
mov edx, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [edx + 028h]
mov ebx, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 028h]
cmp ebx, eax
pop ebx
jne short loc_4afb21
fld dword ptr [edi + 01Ch]
mov ecx, dword ptr [edi + 018h]
fsub dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 018h]
fld dword ptr [edi + 020h]
sub ecx, edx
cmp ecx, 07D0h
fsub dword ptr [esi + 020h]
fld dword ptr [edi + 024h]
fsub dword ptr [esi + 024h]
jl short loc_4afb28
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fOne]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_4afb2e
loc_4afb21:
pop edi
mov al, 1
pop esi
ret 4
loc_4afb28:
fstp st(0)
fstp st(0)
fstp st(0)
loc_4afb2e:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
