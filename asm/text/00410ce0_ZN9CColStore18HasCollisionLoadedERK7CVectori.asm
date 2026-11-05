.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColStore11ms_pColPoolE:byte
extern sub_4104e0:near
extern unk_858ba8:byte
extern unk_858bac:byte
public _ZN9CColStore18HasCollisionLoadedERK7CVectori
public loc_410d10
public loc_410da3
public loc_410db0
public loc_410db2
public loc_410db7
public loc_410dd0
public loc_410dd4
public loc_410de5
public loc_410ded
.text segment byte public use32 'CODE'
_ZN9CColStore18HasCollisionLoadedERK7CVectori:
mov eax, dword ptr [esp + 8]
sub esp, 8
push ebx
push esi
push edi
mov edi, dword ptr [esp + 018h]
push eax
push edi
call near ptr sub_4104e0
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
add esp, 8
mov edx, 1
mov esi, 02Ch
xor ebx, ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_410d10:
mov ecx, dword ptr [eax + 4]
test byte ptr [edx + ecx*1], 080h
jne near ptr loc_410db7
mov ecx, dword ptr [eax]
add ecx, esi
je near ptr loc_410db7
cmp byte ptr [ecx + 029h], bl
je near ptr loc_410db7
mov byte ptr [ecx + 029h], bl
fld dword ptr [edi]
fld dword ptr [ecx]
mov eax, dword ptr [edi + 4]
fsub dword ptr ds:[unk_858bac]
mov dword ptr [esp + 010h], eax
fld st(1)
fcompp
fnstsw ax
test ah, 5
jnp short loc_410db0
fld dword ptr [ecx + 8]
fsub dword ptr ds:[unk_858ba8]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_410db2
fld dword ptr [ecx + 0Ch]
fsub dword ptr ds:[unk_858bac]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_410db2
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_858ba8]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_410db2
cmp byte ptr [ecx + 028h], bl
jne short loc_410db2
cmp edx, 0FFh
jge short loc_410ded
mov esi, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov ecx, edx
imul ecx, ecx, 02Ch
loc_410da3:
mov eax, dword ptr [esi + 4]
test byte ptr [edx + eax*1], 080h
je short loc_410dd0
xor eax, eax
jmp short loc_410dd4
loc_410db0:
fstp st(0)
loc_410db2:
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
loc_410db7:
add esi, 02Ch
inc edx
cmp esi, 02BD4h
jl near ptr loc_410d10
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
loc_410dd0:
mov eax, dword ptr [esi]
add eax, ecx
loc_410dd4:
inc edx
add ecx, 02Ch
cmp eax, ebx
je short loc_410de5
mov byte ptr [eax + 029h], bl
mov esi, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
loc_410de5:
cmp ecx, 02BD4h
jl short loc_410da3
loc_410ded:
pop edi
pop esi
xor al, al
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
