.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask:near
extern _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5eee30:near
extern sub_5ee200:near
public _ZN13CPedAttractor11RegisterPedEP4CPed
public loc_5eee60
public loc_5eee6b
public loc_5eee76
public loc_5eee82
public loc_5eee8e
public loc_5eee92
public loc_5eeea7
public loc_5eeeaf
public loc_5eeebd
public loc_5eeec5
public loc_5eeee1
public loc_5eeee9
public loc_5eef45
public loc_5eef47
.text segment byte public use32 'CODE'
_ZN13CPedAttractor11RegisterPedEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5eee30
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 014h]
cmp ecx, eax
push edi
je short loc_5eee6b
mov edx, dword ptr [esp + 030h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5eee60:
cmp dword ptr [ecx], edx
je short loc_5eee76
add ecx, 4
cmp ecx, eax
jne short loc_5eee60
loc_5eee6b:
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5eeea7
xor edx, edx
jmp short loc_5eeeaf
loc_5eee76:
mov edx, dword ptr [esi + 014h]
lea eax, [ecx + 4]
cmp eax, edx
je short loc_5eee8e
sub ecx, eax
loc_5eee82:
mov edi, dword ptr [eax]
mov dword ptr [ecx + eax*1], edi
add eax, 4
cmp eax, edx
jne short loc_5eee82
loc_5eee8e:
add dword ptr [esi + 014h], -4
loc_5eee92:
xor al, al
mov ecx, dword ptr [esp + 020h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 024h
ret 4
loc_5eeea7:
mov edx, dword ptr [esi + 024h]
sub edx, eax
sar edx, 2
loc_5eeeaf:
mov edi, dword ptr [esi + 010h]
test edi, edi
lea ecx, [esi + 0Ch]
jne short loc_5eeebd
xor eax, eax
jmp short loc_5eeec5
loc_5eeebd:
mov eax, dword ptr [ecx + 8]
sub eax, edi
sar eax, 2
loc_5eeec5:
add eax, edx
cmp eax, dword ptr [esi + 03Ch]
jge short loc_5eee92
lea eax, [esp + 030h]
push eax
call near ptr sub_5ee200
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5eeee1
xor edi, edi
jmp short loc_5eeee9
loc_5eeee1:
mov edi, dword ptr [esi + 024h]
sub edi, eax
sar edi, 2
loc_5eeee9:
mov edx, dword ptr [esi]
lea eax, [esp + 014h]
push eax
push edi
mov ecx, esi
call dword ptr [edx + 0Ch]
mov edx, dword ptr [esi]
lea eax, [esp + 0Ch]
push eax
push edi
mov ecx, esi
call dword ptr [edx + 010h]
mov ecx, dword ptr [esi + 044h]
push 02Ch
mov dword ptr [esp + 0Ch], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je short loc_5eef45
mov edx, dword ptr [esi + 080h]
mov ecx, dword ptr [esp + 8]
push edx
mov edx, dword ptr [esp + 010h]
push edi
push ecx
push edx
lea ecx, [esp + 024h]
push ecx
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii
jmp short loc_5eef47
loc_5eef45:
xor eax, eax
loc_5eef47:
mov edx, dword ptr [esp + 030h]
push eax
push edx
mov ecx, esi
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask
mov ecx, dword ptr [esp + 020h]
pop edi
mov al, 1
mov dword ptr fs:[0], ecx
pop esi
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
