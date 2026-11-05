.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern fZero:byte
extern unk_858c58:byte
extern unk_858fc4:byte
public CGarage__IsStaticPlayerCarEntirelyInside
public loc_44a878
public loc_44a8b7
public loc_44a8d1
public loc_44a8eb
public loc_44a906
public loc_44a928
public loc_44a94a
public loc_44a96c
public loc_44a97b
public loc_44a97d
public loc_44a97f
public loc_44a983
.text segment byte public use32 'CODE'
CGarage__IsStaticPlayerCarEntirelyInside:
push esi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_44a97f
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
test ecx, ecx
je short loc_44a878
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, 9
jne near ptr loc_44a97f
loc_44a878:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_44a97f
push eax
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, eax
mov edx, dword ptr [ecx + 014h]
add esp, 8
test edx, edx
lea eax, [edx + 030h]
jne short loc_44a8b7
lea eax, [ecx + 4]
loc_44a8b7:
fld dword ptr [eax]
fcomp dword ptr [esi + 028h]
fnstsw ax
test ah, 5
jnp near ptr loc_44a97f
test edx, edx
lea eax, [edx + 030h]
jne short loc_44a8d1
lea eax, [ecx + 4]
loc_44a8d1:
fld dword ptr [eax]
fcomp dword ptr [esi + 02Ch]
fnstsw ax
test ah, 041h
je near ptr loc_44a97f
test edx, edx
lea eax, [edx + 030h]
jne short loc_44a8eb
lea eax, [ecx + 4]
loc_44a8eb:
fld dword ptr [eax + 4]
fcomp dword ptr [esi + 030h]
fnstsw ax
test ah, 5
jnp near ptr loc_44a97f
test edx, edx
lea eax, [edx + 030h]
jne short loc_44a906
lea eax, [ecx + 4]
loc_44a906:
fld dword ptr [eax + 4]
fcomp dword ptr [esi + 034h]
fnstsw ax
test ah, 041h
je short loc_44a97f
fld dword ptr [ecx + 044h]
fcomp dword ptr ds:[fZero]
fld dword ptr [ecx + 044h]
fnstsw ax
test ah, 5
jp short loc_44a928
fchs
loc_44a928:
fcom dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_44a97d
fld dword ptr [ecx + 048h]
fcomp dword ptr ds:[fZero]
fld dword ptr [ecx + 048h]
fnstsw ax
test ah, 5
jp short loc_44a94a
fchs
loc_44a94a:
fcom dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_44a97b
fld dword ptr [ecx + 04Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [ecx + 04Ch]
fnstsw ax
test ah, 5
jp short loc_44a96c
fchs
loc_44a96c:
fcom dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_44a983
fstp st(0)
loc_44a97b:
fstp st(0)
loc_44a97d:
fstp st(0)
loc_44a97f:
xor al, al
pop esi
ret
loc_44a983:
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fc4]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_44a97f
push 0
push ecx
mov ecx, esi
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
