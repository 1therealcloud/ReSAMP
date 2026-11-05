.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern fZero:byte
public sub_68c6e0
public loc_68c725
public loc_68c74d
public loc_68c760
public loc_68c779
public loc_68c784
public loc_68c794
public loc_68c7a1
public loc_68c7de
public loc_68c7e2
public loc_68c7e9
.text segment byte public use32 'CODE'
sub_68c6e0:
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
cmp ebp, ecx
je near ptr loc_68c7e2
test ebp, ebp
je near ptr loc_68c7e9
fld dword ptr [ebp + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_68c7e9
test ecx, ecx
je short loc_68c725
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
jne near ptr loc_68c7e9
loc_68c725:
mov ecx, dword ptr [ebx + 8]
test ecx, ecx
je short loc_68c74d
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 03E8h
jne short loc_68c74d
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push ebp
call dword ptr [edx + 018h]
test al, al
je near ptr loc_68c7e9
loc_68c74d:
mov ecx, dword ptr [ebx + 010h]
push esi
push edi
xor edi, edi
add ecx, 07ACh
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_68c760:
mov esi, dword ptr [ecx]
cmp esi, ebp
jne short loc_68c779
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_68c784
loc_68c779:
inc edi
add ecx, 4
cmp edi, 5
jl short loc_68c760
jmp short loc_68c7a1
loc_68c784:
mov ecx, dword ptr [ebx + 0Ch]
test ecx, ecx
lea eax, [ebx + 0Ch]
je short loc_68c794
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68c794:
lea eax, [ebx + 0Ch]
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_68c7a1:
cmp edi, 5
pop edi
pop esi
je short loc_68c7e9
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + 07A8h]
test eax, eax
je short loc_68c7de
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_68c7de
mov eax, dword ptr [eax + 047Ch]
push 0451h
mov ecx, eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_68c7de
push ebp
mov ecx, eax
call near ptr sub_68c6e0
loc_68c7de:
mov byte ptr [ebx + 019h], 0
loc_68c7e2:
pop ebp
mov al, 1
pop ebx
ret 4
loc_68c7e9:
pop ebp
xor al, al
pop ebx
ret 4
.text ends
end
