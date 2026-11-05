.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eab80:near
public sub_5ec5b0
public loc_5ec5c3
public loc_5ec5d0
public loc_5ec600
public loc_5ec610
public loc_5ec61b
public loc_5ec629
public loc_5ec635
public loc_5ec641
.text segment byte public use32 'CODE'
sub_5ec5b0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 034h]
cmp eax, ecx
push edi
je short loc_5ec600
loc_5ec5c3:
cmp dword ptr [eax], ebx
je short loc_5ec5d0
add eax, 014h
cmp eax, ecx
jne short loc_5ec5c3
jmp short loc_5ec600
loc_5ec5d0:
mov ecx, dword ptr [esi + 034h]
mov edi, dword ptr [esp + 010h]
push edi
push ecx
mov edi, esp
mov dword ptr [edi], eax
lea edx, [eax + 014h]
push ecx
mov eax, esp
mov dword ptr [eax], ecx
push ecx
mov eax, esp
mov dword ptr [eax], edx
lea eax, [esp + 020h]
push eax
call near ptr sub_5eab80
mov eax, dword ptr [esi + 034h]
add esp, 014h
add eax, -014h
mov dword ptr [esi + 034h], eax
loc_5ec600:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 014h]
cmp ecx, eax
je short loc_5ec61b
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5ec610:
cmp dword ptr [ecx], ebx
je short loc_5ec629
add ecx, 4
cmp ecx, eax
jne short loc_5ec610
loc_5ec61b:
mov edx, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [edx + 014h]
pop edi
pop esi
pop ebx
ret 4
loc_5ec629:
mov edx, dword ptr [esi + 014h]
lea eax, [ecx + 4]
cmp eax, edx
je short loc_5ec641
sub ecx, eax
loc_5ec635:
mov edi, dword ptr [eax]
mov dword ptr [ecx + eax*1], edi
add eax, 4
cmp eax, edx
jne short loc_5ec635
loc_5ec641:
mov eax, dword ptr [esi + 014h]
add eax, -4
pop edi
mov dword ptr [esi + 014h], eax
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
