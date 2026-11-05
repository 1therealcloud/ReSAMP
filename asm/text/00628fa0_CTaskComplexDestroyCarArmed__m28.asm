.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern fZero:byte
extern sub_628c80:near
extern sub_628da0:near
public CTaskComplexDestroyCarArmed__m28
public loc_628fae
public loc_628fca
public loc_628fe6
public loc_629008
public loc_629021
public loc_62903a
public loc_629052
.text segment byte public use32 'CODE'
CTaskComplexDestroyCarArmed__m28:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_628fae
pop esi
ret 4
loc_628fae:
mov cl, byte ptr [esi + 0Ch]
test cl, cl
push edi
mov edi, dword ptr [esi + 8]
je short loc_628fca
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
pop edi
pop esi
ret 4
loc_628fca:
fld dword ptr [eax + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_628fe6
xor edi, edi
mov eax, edi
pop edi
pop esi
ret 4
loc_628fe6:
mov edx, dword ptr [edi]
push ebx
mov ecx, edi
call dword ptr [edx + 010h]
sub eax, 0387h
je short loc_629008
sub eax, 4
jne short loc_629052
mov ebx, dword ptr [esp + 010h]
push ebx
mov ecx, esi
call near ptr sub_628c80
jmp short loc_629021
loc_629008:
mov ebx, dword ptr [esp + 010h]
push ebx
mov ecx, esi
call near ptr sub_628c80
fld dword ptr [esi + 048h]
fcomp dword ptr [esi + 04Ch]
fnstsw ax
test ah, 5
jnp short loc_62903a
loc_629021:
fld dword ptr [esi + 048h]
fcomp dword ptr [esi + 038h]
fnstsw ax
test ah, 5
jnp short loc_62903a
test dword ptr [ebx + 046Ch], 0200000h
je short loc_629052
loc_62903a:
mov ecx, ebx
push 1
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
push ebx
mov ecx, esi
push 03FCh
call near ptr sub_628da0
mov edi, eax
loc_629052:
pop ebx
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
