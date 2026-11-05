.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern sub_4104e0:near
extern unk_858ba8:byte
extern unk_858bac:byte
public sub_410c00
public loc_410c30
public loc_410cb5
public loc_410cb7
public loc_410cc0
.text segment byte public use32 'CODE'
sub_410c00:
mov eax, dword ptr [esp + 8]
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
push edi
push eax
push ebx
call near ptr sub_4104e0
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
add esp, 8
mov ebp, 1
mov edi, 02Ch
jmp short loc_410c30
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_410c30:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [ecx + ebp*1], 0
js near ptr loc_410cc0
mov esi, dword ptr [eax]
add esi, edi
je short loc_410cc0
mov cl, byte ptr [esi + 029h]
test cl, cl
je short loc_410cc0
fld dword ptr [ebx]
mov edx, dword ptr [ebx + 4]
fld dword ptr [esi]
mov dword ptr [esp + 014h], edx
fsub dword ptr ds:[unk_858bac]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jnp short loc_410cb5
fld dword ptr [esi + 8]
fsub dword ptr ds:[unk_858ba8]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_410cb7
fld dword ptr [esi + 0Ch]
fsub dword ptr ds:[unk_858bac]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
je short loc_410cb7
fld dword ptr [esi + 4]
fsub dword ptr ds:[unk_858ba8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_410cb7
lea eax, [ebp + 061A8h]
push 018h
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_410cb7
loc_410cb5:
fstp st(0)
loc_410cb7:
mov byte ptr [esi + 029h], 0
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
loc_410cc0:
add edi, 02Ch
inc ebp
cmp edi, 02BD4h
jl near ptr loc_410c30
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
