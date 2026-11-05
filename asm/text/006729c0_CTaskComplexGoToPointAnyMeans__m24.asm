.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern sub_6705d0:near
public CTaskComplexGoToPointAnyMeans__m24
public loc_6729f4
public loc_672a05
public loc_672a3b
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAnyMeans__m24:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 020h]
test eax, eax
je short loc_672a05
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_6729f4
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_6729f4
push eax
push 02C6h
mov ecx, edi
call near ptr sub_6705d0
pop edi
ret 4
loc_6729f4:
push eax
push 02BDh
mov ecx, edi
call near ptr sub_6705d0
pop edi
ret 4
loc_672a05:
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je short loc_672a3b
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_672a3b
push esi
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_672a3b
push esi
push 02C6h
mov ecx, edi
call near ptr sub_6705d0
pop esi
pop edi
ret 4
loc_672a3b:
push esi
push 038Ah
mov ecx, edi
call near ptr sub_6705d0
pop esi
pop edi
ret 4
db 090h,090h,090h
.text ends
end
