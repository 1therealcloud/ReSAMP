.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858628:byte
extern unk_858c58:byte
public sub_4eec80
public loc_4eeca0
public loc_4eeca9
public loc_4eecb4
public loc_4eeceb
public loc_4eed01
.text segment byte public use32 'CODE'
sub_4eec80:
mov al, byte ptr [ecx + 0814h]
test al, al
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
jne short loc_4eeceb
xor eax, eax
lea edx, [ecx + 8]
mov esi, 1
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4eeca0:
cmp dword ptr [edx + 018h], esi
jne short loc_4eeca9
cmp dword ptr [edx], edi
je short loc_4eecb4
loc_4eeca9:
inc eax
add edx, 020h
cmp eax, 040h
jl short loc_4eeca0
jmp short loc_4eeceb
loc_4eecb4:
shl eax, 5
add ecx, eax
mov al, byte ptr [ecx + 01Ch]
test al, al
jne short loc_4eed01
fld dword ptr [esp + 010h]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 044h
jnp short loc_4eed01
fld dword ptr [ecx + 010h]
fsub dword ptr [esp + 010h]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jnp short loc_4eed01
mov dword ptr [ecx + 020h], 2
loc_4eeceb:
fld dword ptr [esp + 010h]
mov esi, dword ptr [edi]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
push eax
push edi
call dword ptr [esi + 03Ch]
loc_4eed01:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
