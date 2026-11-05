.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern dummy_608500:near
extern dummy_608520:near
extern sub_608580:near
extern sub_681bd0:near
public sub_4ba7c0
public loc_4ba7ef
public loc_4ba830
public loc_4ba84f
public loc_4ba865
public loc_4ba882
public loc_4ba8a8
.text segment byte public use32 'CODE'
sub_4ba7c0:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0Ch]
push edi
mov edi, ecx
cmp eax, 3
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 047Ch]
jne short loc_4ba84f
mov ebx, dword ptr [ecx + 010h]
test ebx, ebx
je short loc_4ba830
mov edx, dword ptr [ebx]
push esi
push 1
push eax
mov ecx, ebx
call dword ptr [edx + 018h]
test al, al
jne short loc_4ba830
loc_4ba7ef:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ebx]
push esi
push 0
push ecx
mov ecx, ebx
call dword ptr [eax + 018h]
mov edx, dword ptr [edi]
mov eax, dword ptr [edx + 047Ch]
push 0
push esi
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
push esi
mov edi, eax
call near ptr sub_608580
add esp, 4
test eax, eax
je near ptr loc_4ba8a8
push edi
mov ecx, eax
call near ptr dummy_608500
pop edi
pop esi
pop ebx
ret 0Ch
loc_4ba830:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 040h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [ecx + 047Ch]
add ecx, 4
mov ebx, eax
call near ptr sub_681bd0
push 1
push 3
jmp short loc_4ba882
loc_4ba84f:
mov ebx, dword ptr [ecx + 014h]
test ebx, ebx
je short loc_4ba865
mov edx, dword ptr [ebx]
push esi
push 1
push eax
mov ecx, ebx
call dword ptr [edx + 018h]
test al, al
je short loc_4ba7ef
loc_4ba865:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 040h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [ecx + 047Ch]
add ecx, 4
mov ebx, eax
call near ptr sub_681bd0
push 1
push 4
loc_4ba882:
mov edx, dword ptr [edi]
mov ecx, dword ptr [edx + 047Ch]
add ecx, 4
push ebx
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push esi
call near ptr sub_608580
add esp, 4
test eax, eax
je short loc_4ba8a8
mov ecx, eax
push ebx
call near ptr dummy_608520
loc_4ba8a8:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
