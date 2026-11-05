.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
public _ZN7CCopPed17AddCriminalToKillEP4CPed
public loc_5ddf24
public loc_5ddf49
public loc_5ddf70
public loc_5ddf83
public loc_5ddf8b
public loc_5de013
public loc_5de023
public loc_5de02f
public loc_5de032
.text segment byte public use32 'CODE'
_ZN7CCopPed17AddCriminalToKillEP4CPed:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
test esi, esi
mov ebp, ecx
push edi
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 010h], 0FFFFFFFFh
je near ptr loc_5de02f
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_5de02f
mov eax, dword ptr [esi + 0598h]
cmp eax, 6
je near ptr loc_5de02f
cmp eax, 012h
je near ptr loc_5de02f
cmp eax, 013h
je near ptr loc_5de02f
cmp eax, 018h
jge near ptr loc_5de02f
cmp byte ptr [esi + 0484h], 2
je near ptr loc_5de02f
add ebp, 07ACh
mov edi, ebp
mov ebx, 5
loc_5ddf24:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5ddf49
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_5ddf49
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_5ddf49:
add edi, 4
dec ebx
jne short loc_5ddf24
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_5de02f
xor eax, eax
mov edx, ebp
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5ddf70:
mov ecx, dword ptr [edx]
test ecx, ecx
jne short loc_5ddf83
cmp dword ptr [esp + 010h], -1
jne short loc_5ddf83
mov dword ptr [esp + 010h], eax
jmp short loc_5ddf8b
loc_5ddf83:
cmp ecx, esi
je near ptr loc_5de032
loc_5ddf8b:
inc eax
add edx, 4
cmp eax, 5
jl short loc_5ddf70
mov ebx, dword ptr [esp + 010h]
cmp ebx, -1
je near ptr loc_5de023
mov edi, dword ptr [esp + 014h]
lea eax, [edi + ebx*4 + 07ACh]
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esi + 0478h]
mov ebp, dword ptr [esi + 0470h]
or eax, 0800h
mov dword ptr [esi + 0478h], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0493E0h
mov dword ptr [esi + 054Ch], eax
mov eax, dword ptr [esi + 058Ch]
mov ecx, 040h
or ebp, ecx
test eax, eax
mov dword ptr [esi + 0470h], ebp
mov dword ptr [esi + 0790h], 03E99999Ah
je short loc_5de013
mov word ptr [eax + 04A6h], 0FFh
mov eax, dword ptr [esi + 058Ch]
or byte ptr [eax + 042Ch], cl
loc_5de013:
mov ecx, dword ptr [edi + 07A8h]
test ecx, ecx
je short loc_5de023
push esi
call near ptr _ZN7CCopPed17AddCriminalToKillEP4CPed
loc_5de023:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
add esp, 8
ret 4
loc_5de02f:
or eax, 0FFFFFFFFh
loc_5de032:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 4
db 090h,090h,090h,090h
.text ends
end
