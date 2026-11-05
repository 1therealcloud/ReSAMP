.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_533610:near
extern sub_5526a0:near
public sub_552a90
public loc_552aa0
public loc_552ab1
public loc_552ab7
public loc_552ac0
public loc_552ada
.text segment byte public use32 'CODE'
sub_552a90:
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 010h]
test eax, eax
lea ecx, [ebp + 010h]
push esi
push edi
je short loc_552ab7
loc_552aa0:
mov edx, dword ptr [esp + 014h]
cmp dword ptr [eax], edx
je short loc_552ab1
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_552aa0
jmp short loc_552ab7
loc_552ab1:
push edx
call near ptr sub_533610
loc_552ab7:
mov ebx, dword ptr [esp + 018h]
xor esi, esi
lea edi, [ebp + 014h]
loc_552ac0:
push esi
push ebx
mov ecx, ebp
call near ptr sub_5526a0
test al, al
je short loc_552ada
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [edi]
push ebx
push eax
call near ptr sub_552a90
loc_552ada:
inc esi
add edi, 4
cmp esi, 4
jl short loc_552ac0
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
