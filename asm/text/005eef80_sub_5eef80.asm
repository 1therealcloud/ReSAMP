.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexUseAttractor__ctor:near
extern CTaskComplexWaitAtAttractor__ctor:near
extern CTask_86E258__constructor:near
extern _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask:near
extern _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5eef80:near
extern sub_5eb550:near
extern sub_5ec220:near
extern sub_5ee200:near
public sub_5eef80
public loc_5eefb0
public loc_5eefc3
public loc_5eefe0
public loc_5eeff1
public loc_5ef007
public loc_5ef013
public loc_5ef023
public loc_5ef02b
public loc_5ef082
public loc_5ef084
public loc_5ef09e
public loc_5ef0a2
public loc_5ef0dd
public loc_5ef101
public loc_5ef130
public loc_5ef132
.text segment byte public use32 'CODE'
sub_5eef80:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_5eef80
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 024h]
cmp eax, ecx
push edi
je short loc_5eefc3
jmp short loc_5eefb0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5eefb0:
mov ebx, dword ptr [esp + 038h]
cmp dword ptr [eax], ebx
je near ptr loc_5ef0a2
add eax, 4
cmp eax, ecx
jne short loc_5eefb0
loc_5eefc3:
lea eax, [esp + 038h]
lea ecx, [esi + 01Ch]
push eax
call near ptr sub_5ee200
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 014h]
cmp eax, ecx
je short loc_5ef007
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5eefe0:
mov edx, dword ptr [esp + 038h]
cmp dword ptr [eax], edx
je short loc_5eeff1
add eax, 4
cmp eax, ecx
jne short loc_5eefe0
jmp short loc_5ef007
loc_5eeff1:
push ecx
mov ecx, esp
mov dword ptr [esp + 018h], esp
mov dword ptr [ecx], eax
lea eax, [esp + 018h]
push eax
lea ecx, [esi + 0Ch]
call near ptr sub_5ec220
loc_5ef007:
mov ebx, dword ptr [esi + 010h]
cmp ebx, dword ptr [esi + 014h]
je near ptr loc_5ef09e
loc_5ef013:
mov ebp, dword ptr [ebx]
mov eax, dword ptr [esi + 020h]
add ebx, 4
test eax, eax
jne short loc_5ef023
xor edi, edi
jmp short loc_5ef02b
loc_5ef023:
mov edi, dword ptr [esi + 024h]
sub edi, eax
sar edi, 2
loc_5ef02b:
mov edx, dword ptr [esi]
lea eax, [esp + 01Ch]
push eax
push edi
mov ecx, esi
call dword ptr [edx + 0Ch]
mov edx, dword ptr [esi]
lea eax, [esp + 014h]
push eax
push edi
mov ecx, esi
call dword ptr [edx + 010h]
mov ecx, dword ptr [esi + 044h]
push 02Ch
mov dword ptr [esp + 014h], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 030h], 0
je short loc_5ef082
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push 4
push edi
push edx
push ecx
lea edx, [esp + 02Ch]
push edx
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii
jmp short loc_5ef084
loc_5ef082:
xor eax, eax
loc_5ef084:
push eax
push ebp
mov ecx, esi
mov dword ptr [esp + 038h], 0FFFFFFFFh
call near ptr _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask
cmp ebx, dword ptr [esi + 014h]
jne near ptr loc_5ef013
loc_5ef09e:
mov ebx, dword ptr [esp + 038h]
loc_5ef0a2:
mov eax, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [eax + 8]
test al, al
je short loc_5ef101
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx]
cmp eax, 7
jne short loc_5ef0dd
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 038h], eax
test eax, eax
mov dword ptr [esp + 030h], 1
je short loc_5ef130
push esi
mov ecx, eax
call near ptr CTask_86E258__constructor
jmp short loc_5ef132
loc_5ef0dd:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 038h], eax
test eax, eax
mov dword ptr [esp + 030h], 2
je short loc_5ef130
push esi
mov ecx, eax
call near ptr CTaskComplexUseAttractor__ctor
jmp short loc_5ef132
loc_5ef101:
push 014h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 038h], edi
test edi, edi
mov dword ptr [esp + 030h], 3
je short loc_5ef130
push ebx
mov ecx, esi
call near ptr sub_5eb550
push eax
push esi
mov ecx, edi
call near ptr CTaskComplexWaitAtAttractor__ctor
jmp short loc_5ef132
loc_5ef130:
xor eax, eax
loc_5ef132:
push eax
mov ecx, esi
push ebx
mov dword ptr [esp + 038h], 0FFFFFFFFh
call near ptr _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask
mov ecx, dword ptr [esp + 028h]
pop edi
pop esi
pop ebp
mov al, 1
mov dword ptr fs:[0], ecx
pop ebx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
