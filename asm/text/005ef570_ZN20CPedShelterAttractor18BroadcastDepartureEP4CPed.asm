.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask:near
extern _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5ef570:near
public _ZN20CPedShelterAttractor18BroadcastDepartureEP4CPed
public loc_5ef599
public loc_5ef5a1
public loc_5ef5b2
public loc_5ef5c7
public loc_5ef5cf
public loc_5ef5d6
public loc_5ef5e0
public loc_5ef5ed
public loc_5ef600
public loc_5ef617
public loc_5ef61b
public loc_5ef630
public loc_5ef63c
public loc_5ef64f
public loc_5ef65b
public loc_5ef665
public loc_5ef676
public loc_5ef67e
public loc_5ef6d5
public loc_5ef6d7
public loc_5ef6f5
public loc_5ef6f7
.text segment byte public use32 'CODE'
_ZN20CPedShelterAttractor18BroadcastDepartureEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_5ef570
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push ebx
push ebp
mov ebx, ecx
mov ecx, dword ptr [ebx + 020h]
test ecx, ecx
push esi
push edi
jne short loc_5ef599
xor eax, eax
jmp short loc_5ef5a1
loc_5ef599:
mov eax, dword ptr [ebx + 024h]
sub eax, ecx
sar eax, 2
loc_5ef5a1:
xor esi, esi
test eax, eax
mov dword ptr [esp + 010h], esi
jle short loc_5ef5cf
mov ecx, dword ptr [ebx + 020h]
mov edx, dword ptr [esp + 038h]
loc_5ef5b2:
cmp dword ptr [ecx + esi*4], edx
je short loc_5ef5c7
inc esi
cmp esi, eax
jl short loc_5ef5b2
mov dword ptr [esp + 010h], esi
xor al, al
jmp near ptr loc_5ef6f7
loc_5ef5c7:
test esi, esi
mov dword ptr [esp + 010h], esi
jge short loc_5ef5d6
loc_5ef5cf:
xor al, al
jmp near ptr loc_5ef6f7
loc_5ef5d6:
mov ecx, dword ptr [ebx + 030h]
mov eax, dword ptr [ebx + 034h]
cmp ecx, eax
je short loc_5ef61b
loc_5ef5e0:
cmp dword ptr [ecx], edx
je short loc_5ef5ed
add ecx, 014h
cmp ecx, eax
jne short loc_5ef5e0
jmp short loc_5ef61b
loc_5ef5ed:
mov edx, dword ptr [ebx + 034h]
lea eax, [ecx + 014h]
cmp eax, edx
je short loc_5ef617
mov ebp, ecx
sub ebp, eax
jmp short loc_5ef600
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ef600:
lea edi, [eax + ebp*1]
mov esi, eax
add eax, 014h
cmp eax, edx
mov ecx, 5
rep movsd
jne short loc_5ef600
mov esi, dword ptr [esp + 010h]
loc_5ef617:
add dword ptr [ebx + 034h], -014h
loc_5ef61b:
mov edx, dword ptr [ebx + 020h]
mov ecx, dword ptr [ebx + 024h]
lea edx, [edx + esi*4]
lea eax, [edx + 4]
cmp eax, ecx
je short loc_5ef63c
sub edx, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ef630:
mov esi, dword ptr [eax]
mov dword ptr [edx + eax*1], esi
add eax, 4
cmp eax, ecx
jne short loc_5ef630
loc_5ef63c:
add dword ptr [ebx + 024h], -4
mov eax, dword ptr [ebx + 010h]
xor edi, edi
cmp eax, edi
jne short loc_5ef64f
mov dword ptr [esp + 038h], edi
jmp short loc_5ef65b
loc_5ef64f:
mov ecx, dword ptr [ebx + 014h]
sub ecx, eax
sar ecx, 2
mov dword ptr [esp + 038h], ecx
loc_5ef65b:
cmp dword ptr [esp + 038h], edi
jle near ptr loc_5ef6f5
loc_5ef665:
mov eax, dword ptr [ebx + 010h]
mov ebp, dword ptr [eax + edi*4]
mov eax, dword ptr [ebx + 020h]
test eax, eax
jne short loc_5ef676
xor esi, esi
jmp short loc_5ef67e
loc_5ef676:
mov esi, dword ptr [ebx + 024h]
sub esi, eax
sar esi, 2
loc_5ef67e:
mov eax, dword ptr [ebx]
lea ecx, [esp + 01Ch]
push ecx
push esi
mov ecx, ebx
call dword ptr [eax + 0Ch]
mov edx, dword ptr [ebx]
lea eax, [esp + 014h]
push eax
push esi
mov ecx, ebx
call dword ptr [edx + 010h]
mov ecx, dword ptr [ebx + 044h]
push 02Ch
mov dword ptr [esp + 014h], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 030h], 0
je short loc_5ef6d5
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push 4
push esi
push edx
push ecx
lea edx, [esp + 02Ch]
push edx
push ebx
mov ecx, eax
call near ptr _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii
jmp short loc_5ef6d7
loc_5ef6d5:
xor eax, eax
loc_5ef6d7:
push eax
push ebp
mov ecx, ebx
mov dword ptr [esp + 038h], 0FFFFFFFFh
call near ptr _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask
mov eax, dword ptr [esp + 038h]
inc edi
cmp edi, eax
jl near ptr loc_5ef665
loc_5ef6f5:
mov al, 1
loc_5ef6f7:
mov ecx, dword ptr [esp + 028h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 024h
ret 4
db 090h,090h,090h,090h
.text ends
end
