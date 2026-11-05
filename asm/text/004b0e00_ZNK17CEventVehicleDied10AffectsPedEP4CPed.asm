.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed7IsAliveEv:near
public _ZNK17CEventVehicleDied10AffectsPedEP4CPed
public loc_4b0e13
public loc_4b0e1a
public loc_4b0e4b
.text segment byte public use32 'CODE'
_ZNK17CEventVehicleDied10AffectsPedEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_4b0e1a
loc_4b0e13:
pop edi
xor al, al
pop esi
ret 4
loc_4b0e1a:
mov al, byte ptr [esi + 010h]
test al, al
jne short loc_4b0e4b
mov eax, dword ptr [edi + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
setne al
test al, al
mov byte ptr [esi + 010h], al
jne short loc_4b0e4b
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_4b0e13
loc_4b0e4b:
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_4b0e13
cmp dword ptr [edi + 058Ch], esi
pop edi
sete al
pop esi
ret 4
.text ends
end
