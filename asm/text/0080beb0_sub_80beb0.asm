.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_80b490:near
public sub_80beb0
public loc_80bed7
public loc_80bef0
public loc_80bf0e
.text segment byte public use32 'CODE'
sub_80beb0:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_80bf0e
mov eax, dword ptr [esp + 018h]
test eax, eax
jle short loc_80bef0
push ebp
mov ebp, dword ptr [esp + 014h]
push edi
lea ebx, [eax - 1]
mov eax, dword ptr [esp + 01Ch]
add esi, 01Ch
mov edi, 010h
loc_80bed7:
push ebx
push eax
mov eax, dword ptr [esi]
push ebp
push eax
call near ptr sub_80beb0
add esp, 010h
add esi, 4
dec edi
jne short loc_80bed7
pop edi
pop ebp
pop esi
pop ebx
ret
loc_80bef0:
mov ebx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push esi
lea edx, [ecx + ebx*4]
push edx
call near ptr sub_80b490
add esp, 8
mov byte ptr [esi + 018h], bl
inc ebx
mov eax, ebx
pop esi
pop ebx
ret
loc_80bf0e:
mov eax, dword ptr [esp + 014h]
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
