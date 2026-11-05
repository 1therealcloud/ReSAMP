.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb:near
extern sub_6677c0:near
public sub_672bd0
public loc_672c09
public loc_672c35
.text segment byte public use32 'CODE'
sub_672bd0:
mov al, byte ptr [esp + 010h]
test al, al
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
jne short loc_672c09
mov ecx, dword ptr [esi + 01Ch]
push edi
call near ptr sub_6677c0
test al, al
je short loc_672c09
fld dword ptr [esi + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 044h
jp short loc_672c09
fld dword ptr [esi + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 044h
jnp short loc_672c35
loc_672c09:
mov ecx, dword ptr [esi + 01Ch]
push edi
call near ptr _ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [esi + 020h]
or eax, 1
mov dword ptr [esi + 018h], ecx
mov word ptr [esi + 012h], 0
mov word ptr [esi + 0Eh], 0
mov dword ptr [esi + 020h], eax
loc_672c35:
pop edi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
