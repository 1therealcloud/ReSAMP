.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK9CPhysical:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_653ae0:near
extern sub_653b40:near
extern sub_6560e0:near
extern unk_86f120:byte
extern unk_86f128:byte
public sub_656300
public loc_65632e
public loc_656334
public loc_656352
public loc_656370
.text segment byte public use32 'CODE'
sub_656300:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
mov edi, dword ptr [esp + 018h]
push eax
push edi
call near ptr _ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK9CPhysical
add esp, 8
mov ecx, edi
mov dword ptr [esi + 014h], eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_65632e
fld dword ptr ds:[unk_86f128]
jmp short loc_656334
loc_65632e:
fld dword ptr ds:[unk_86f120]
loc_656334:
fcomp dword ptr [esi + 010h]
mov ecx, esi
fnstsw ax
test ah, 5
jp short loc_656352
push 01FAh
call near ptr sub_6560e0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_656352:
push edi
call near ptr sub_653ae0
test al, al
je short loc_656370
push 01FBh
mov ecx, esi
call near ptr sub_6560e0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_656370:
mov ecx, dword ptr [esi + 0Ch]
push ecx
lea edx, [esp + 0Ch]
push edi
push edx
call near ptr sub_653b40
mov edx, dword ptr [eax]
lea ecx, [esi + 01Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [ecx + 8], eax
push 01F6h
mov ecx, esi
call near ptr sub_6560e0
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
