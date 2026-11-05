.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6705d0:near
public CTaskComplexGoToPointAnyMeans__m20
public loc_6728ec
public loc_672904
public loc_672931
public loc_672945
public loc_672968
public loc_672979
public loc_672995
public loc_67299c
public loc_6729a1
public loc_6729af
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAnyMeans__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0340h
jg near ptr loc_672979
je near ptr loc_672945
sub eax, 02BDh
je short loc_672904
sub eax, 3
je short loc_6728ec
sub eax, 6
jne near ptr loc_6729af
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 02C0h
mov ecx, esi
call near ptr sub_6705d0
mov edi, eax
pop edi
pop esi
ret 4
loc_6728ec:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0387h
mov ecx, esi
call near ptr sub_6705d0
mov edi, eax
pop edi
pop esi
ret 4
loc_672904:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_672931
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_672931
push eax
push 02C6h
mov ecx, esi
call near ptr sub_6705d0
mov edi, eax
pop edi
pop esi
ret 4
loc_672931:
push eax
push 038Ah
mov ecx, esi
call near ptr sub_6705d0
mov edi, eax
pop edi
pop esi
ret 4
loc_672945:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
je short loc_672968
push 02C6h
call near ptr sub_6705d0
mov edi, eax
pop edi
pop esi
ret 4
loc_672968:
push 038Ah
call near ptr sub_6705d0
mov edi, eax
pop edi
pop esi
ret 4
loc_672979:
sub eax, 0387h
je short loc_67299c
sub eax, 3
je short loc_672995
sub eax, 018Ch
jne short loc_6729af
xor edi, edi
mov eax, edi
pop edi
pop esi
ret 4
loc_672995:
mov eax, dword ptr [esp + 0Ch]
push eax
jmp short loc_6729a1
loc_67299c:
mov ecx, dword ptr [esp + 0Ch]
push ecx
loc_6729a1:
push 0516h
mov ecx, esi
call near ptr sub_6705d0
mov edi, eax
loc_6729af:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
