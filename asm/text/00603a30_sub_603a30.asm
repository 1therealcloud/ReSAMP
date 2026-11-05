.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedIntelligence__?ScanPedsForAction:near
extern _ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi:near
extern _ZNK4CPed7IsAliveEv:near
extern dummy_4B8CA0:near
extern sub_608750:near
public sub_603a30
public loc_603a48
public loc_603a6f
public loc_603a83
public loc_603a87
public loc_603a8b
public loc_603adb
public loc_603ae3
.text segment byte public use32 'CODE'
sub_603a30:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_603a48
pop edi
pop esi
ret 4
loc_603a48:
cmp byte ptr [esi + 0484h], 2
push ebx
jne short loc_603a83
mov al, byte ptr [edi + 0Ch]
test al, al
jne short loc_603a83
mov eax, dword ptr [esi + 046Ch]
xor bl, bl
test ah, 1
je short loc_603a6f
mov al, byte ptr [edi + 0Dh]
test al, al
je short loc_603a6f
mov bl, 1
loc_603a6f:
push esi
call near ptr sub_608750
add esp, 4
test eax, eax
je short loc_603a87
mov al, byte ptr [edi + 0Eh]
test al, al
je short loc_603a87
loc_603a83:
mov bl, 1
jmp short loc_603a8b
loc_603a87:
test bl, bl
je short loc_603ae3
loc_603a8b:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
mov edi, eax
test edi, edi
je short loc_603ae3
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 024h
jne short loc_603ae3
mov ecx, dword ptr [esi + 047Ch]
mov eax, dword ptr [ecx + 0C4h]
test eax, eax
je short loc_603adb
push 06A4h
push esi
mov ecx, edi
call near ptr _ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi
test al, al
je short loc_603adb
mov ecx, dword ptr [esi + 047Ch]
call near ptr CPedIntelligence__?ScanPedsForAction
test al, al
jne short loc_603ae3
loc_603adb:
pop ebx
pop edi
xor al, al
pop esi
ret 4
loc_603ae3:
mov al, bl
pop ebx
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
