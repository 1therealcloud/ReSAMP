.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager14SetNextSubTaskEP5CTask:near
extern sub_681a80:near
public _ZN12CTaskManager11ManageTasksEv
public loc_681c20
public loc_681c31
public loc_681c43
public loc_681c50
public loc_681c68
public loc_681c75
public loc_681c7b
public loc_681c80
public loc_681c8c
public loc_681ca0
public loc_681cad
public loc_681cd0
public loc_681cdd
public loc_681ce9
public loc_681cf2
public loc_681cff
public loc_681d30
public loc_681d3f
public loc_681d4c
public loc_681d53
public loc_681d60
public loc_681d67
public loc_681d71
public loc_681d90
public loc_681dca
public loc_681dd1
public loc_681de5
.text segment byte public use32 'CODE'
_ZN12CTaskManager11ManageTasksEv:
push ecx
push ebx
push ebp
push esi
push edi
mov esi, ecx
xor edi, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_681c20:
cmp dword ptr [esi + edi*4], 0
jne short loc_681c31
inc edi
cmp edi, 5
jl short loc_681c20
jmp near ptr loc_681d53
loc_681c31:
cmp edi, -1
jle near ptr loc_681d53
mov eax, dword ptr [esi + edi*4]
xor ebx, ebx
test eax, eax
je short loc_681c50
loc_681c43:
mov edx, dword ptr [eax]
mov ecx, eax
mov ebx, eax
call dword ptr [edx + 8]
test eax, eax
jne short loc_681c43
loc_681c50:
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 0Ch]
test al, al
jne short loc_681c75
mov ecx, dword ptr [esi + edi*4]
test ecx, ecx
je short loc_681c68
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_681c68:
mov dword ptr [esi + edi*4], 0
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_681c75:
xor eax, eax
xor bl, bl
jmp short loc_681c80
loc_681c7b:
mov eax, dword ptr [esp + 010h]
nop
loc_681c80:
inc eax
cmp eax, 0Ah
mov dword ptr [esp + 010h], eax
jle short loc_681c8c
mov bl, 1
loc_681c8c:
mov eax, dword ptr [esi + edi*4]
push eax
mov ecx, esi
call near ptr sub_681a80
mov eax, dword ptr [esi + edi*4]
xor ebp, ebp
test eax, eax
je short loc_681cad
loc_681ca0:
mov edx, dword ptr [eax]
mov ecx, eax
mov ebp, eax
call dword ptr [edx + 8]
test eax, eax
jne short loc_681ca0
loc_681cad:
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 0Ch]
test al, al
jne short loc_681ce9
mov ecx, dword ptr [ebp + 4]
push ecx
mov ecx, esi
call near ptr _ZN12CTaskManager14SetNextSubTaskEP5CTask
mov eax, dword ptr [esi + edi*4]
xor ebp, ebp
test eax, eax
je short loc_681cdd
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_681cd0:
mov edx, dword ptr [eax]
mov ecx, eax
mov ebp, eax
call dword ptr [edx + 8]
test eax, eax
jne short loc_681cd0
loc_681cdd:
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 0Ch]
test al, al
je short loc_681d30
loc_681ce9:
mov eax, dword ptr [esi + edi*4]
xor ebp, ebp
test eax, eax
je short loc_681cff
loc_681cf2:
mov edx, dword ptr [eax]
mov ecx, eax
mov ebp, eax
call dword ptr [edx + 8]
test eax, eax
jne short loc_681cf2
loc_681cff:
mov ecx, dword ptr [esi + 02Ch]
mov eax, dword ptr [ebp]
push ecx
mov ecx, ebp
call dword ptr [eax + 01Ch]
test al, al
je short loc_681d53
mov edx, dword ptr [ebp + 4]
push edx
mov ecx, esi
call near ptr _ZN12CTaskManager14SetNextSubTaskEP5CTask
mov ecx, dword ptr [esi + edi*4]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
je short loc_681d3f
test bl, bl
je near ptr loc_681c7b
jmp short loc_681d53
loc_681d30:
mov ecx, dword ptr [esi + edi*4]
test ecx, ecx
je short loc_681d4c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
jmp short loc_681d4c
loc_681d3f:
mov ecx, dword ptr [esi + edi*4]
test ecx, ecx
je short loc_681d4c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_681d4c:
mov dword ptr [esi + edi*4], 0
loc_681d53:
lea ebp, [esi + 014h]
mov dword ptr [esp + 010h], 6
mov edi, edi
loc_681d60:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_681dd1
loc_681d67:
push edi
mov ecx, esi
call near ptr sub_681a80
mov eax, edi
loc_681d71:
mov edx, dword ptr [eax]
mov ecx, eax
mov ebx, eax
call dword ptr [edx + 8]
test eax, eax
jne short loc_681d71
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 0Ch]
test al, al
je short loc_681de5
mov eax, edi
jmp short loc_681d90
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_681d90:
mov edx, dword ptr [eax]
mov ecx, eax
mov ebx, eax
call dword ptr [edx + 8]
test eax, eax
jne short loc_681d90
mov ecx, dword ptr [esi + 02Ch]
mov eax, dword ptr [ebx]
push ecx
mov ecx, ebx
call dword ptr [eax + 01Ch]
test al, al
je short loc_681dd1
mov edx, dword ptr [ebx + 4]
push edx
mov ecx, esi
call near ptr _ZN12CTaskManager14SetNextSubTaskEP5CTask
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
test eax, eax
jne short loc_681d67
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
loc_681dca:
mov dword ptr [ebp], 0
loc_681dd1:
mov eax, dword ptr [esp + 010h]
add ebp, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_681d60
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_681de5:
mov edx, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [edx]
jmp short loc_681dca
db 090h
.text ends
end
