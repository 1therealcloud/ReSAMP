.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_509760:near
extern sub_6699e0:near
extern sub_66efa0:near
public sub_671750
public loc_67179e
public loc_6717e2
public loc_6717f9
.text segment byte public use32 'CODE'
sub_671750:
mov al, byte ptr [esp + 018h]
push ebx
push esi
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
jne short loc_67179e
lea eax, [esi + 0Ch]
push edi
push eax
call near ptr sub_509760
add esp, 8
test al, al
jne short loc_67179e
fld dword ptr [esi + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 044h
jp short loc_67179e
fld dword ptr [esi + 020h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 044h
jp short loc_67179e
fld dword ptr [esi + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 044h
jnp short loc_6717f9
loc_67179e:
mov edx, dword ptr [edi]
lea ecx, [esi + 0Ch]
mov dword ptr [ecx], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esi + 04Ch]
test al, 8
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
je short loc_6717e2
and eax, 0FFFFFFDFh
or eax, 040h
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 05Ch], ebx
mov dword ptr [esi + 04Ch], eax
loc_6717e2:
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, esi
call near ptr sub_66efa0
mov ecx, esi
call near ptr sub_6699e0
or dword ptr [esi + 04Ch], 4
loc_6717f9:
pop edi
pop esi
pop ebx
ret 018h
db 090h
.text ends
end
