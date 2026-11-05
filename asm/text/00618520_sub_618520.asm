.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_617530:near
extern sub_6175d0:near
public sub_618520
public loc_618535
public loc_618544
public loc_618546
public loc_618568
public loc_61856d
.text segment byte public use32 'CODE'
sub_618520:
mov edx, dword ptr [ecx + 0Ch]
push ebx
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_618544
mov esi, dword ptr [ecx + 010h]
mov edi, dword ptr [esp + 010h]
mov ecx, esi
loc_618535:
mov ebx, dword ptr [ecx]
cmp dword ptr [ebx + 8], edi
je short loc_618568
inc eax
add ecx, 4
cmp eax, edx
jl short loc_618535
loc_618544:
xor ecx, ecx
loc_618546:
mov eax, dword ptr [esp + 020h]
test eax, eax
pop edi
pop esi
pop ebx
je short loc_61856d
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_6175d0
ret 014h
loc_618568:
mov ecx, dword ptr [esi + eax*4]
jmp short loc_618546
loc_61856d:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 0Ch]
push eax
push edx
call near ptr sub_617530
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
