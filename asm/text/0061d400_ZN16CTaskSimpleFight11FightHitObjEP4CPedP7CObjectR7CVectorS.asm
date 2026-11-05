.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN4Fx_c14AddPunchImpactER7CVectorS1_i:near
extern _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType:near
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern fZero:byte
extern g_fx:byte
extern sub_61c740:near
extern unk_85862c:byte
extern unk_858ef4:byte
extern unk_858f40:byte
extern unk_86d6b0:byte
extern unk_c16f0c:byte
public _ZN16CTaskSimpleFight11FightHitObjEP4CPedP7CObjectR7CVectorS5_sh
public loc_61d474
public loc_61d494
public loc_61d4c3
public loc_61d4cf
public loc_61d4d2
public loc_61d54b
public loc_61d54f
public loc_61d5a1
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleFight11FightHitObjEP4CPedP7CObjectR7CVectorS5_sh:
sub esp, 024h
mov eax, dword ptr [esp + 034h]
push ebx
push ebp
mov ebp, ecx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
push edi
mov edi, dword ptr [esp + 038h]
mov dword ptr [esp + 010h], ecx
push edi
mov ecx, ebp
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr sub_61c740
fstp dword ptr [esp + 044h]
mov esi, dword ptr [esp + 03Ch]
cmp byte ptr [esi + 0144h], 0C8h
jae near ptr loc_61d54b
test byte ptr [esi + 040h], 4
jne near ptr loc_61d54b
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_86d6b0]
fnstsw ax
test ah, 5
jp near ptr loc_61d54b
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_61d474
test eax, 040000h
je short loc_61d494
loc_61d474:
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_61d494
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_61d494:
mov eax, dword ptr [esi + 01Ch]
test al, 4
mov ebx, dword ptr [esp + 040h]
jne near ptr loc_61d54f
test eax, 040000h
jne near ptr loc_61d54f
mov al, byte ptr [esi + 040h]
fld dword ptr ds:[unk_858f40]
test al, al
jns short loc_61d4c3
fstp st(0)
fld dword ptr ds:[unk_858ef4]
loc_61d4c3:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_61d4cf
add eax, 030h
jmp short loc_61d4d2
loc_61d4cf:
lea eax, [esi + 4]
loc_61d4d2:
fld dword ptr [ebx]
push 1
fsub dword ptr [eax]
sub esp, 0Ch
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [ebx + 8]
mov edx, dword ptr [esp + 030h]
fsub dword ptr [eax + 8]
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 034h]
fmul st(0), st(1)
mov dword ptr [eax + 8], ecx
sub esp, 0Ch
mov edx, esp
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
mov dword ptr [edx], eax
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 048h]
fmul st(0), st(1)
mov dword ptr [edx + 4], ecx
mov ecx, esi
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
fstp st(0)
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
jmp short loc_61d54f
loc_61d54b:
mov ebx, dword ptr [esp + 040h]
loc_61d54f:
movsx ecx, byte ptr [edi + 0718h]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_85862c]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + edi*1 + 05A0h]
push edx
push edi
lea eax, [esp + 018h]
push eax
push ebx
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
cmp dword ptr [ecx + edi*1 + 05A0h], 9
jne short loc_61d5a1
push 09Bh
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_61d5a1:
movsx eax, byte ptr [ebp + 024h]
mov edx, dword ptr [esp + 04Ch]
imul eax, eax, 022h
movsx ecx, byte ptr [ebp + 025h]
push 0
push 0
push edx
push esi
push 03F800000h
add eax, ecx
mov edx, dword ptr [eax*4 + unk_c16f0c]
push 0
push edx
lea ecx, [edi + 0138h]
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
push 4
lea eax, [esp + 014h]
push eax
push ebx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c14AddPunchImpactER7CVectorS1_i
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 018h
db 090h,090h
.text ends
end
