.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
public _ZNK16CPedIntelligence11GetTaskHoldEb
public loc_601025
public loc_601056
public loc_60105c
.text segment byte public use32 'CODE'
_ZNK16CPedIntelligence11GetTaskHoldEb:
push esi
lea esi, [ecx + 4]
push 4
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601025
push 4
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0133h
jne short loc_601025
push 4
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
pop esi
ret 4
loc_601025:
mov al, byte ptr [esp + 8]
test al, al
jne short loc_60105c
mov ecx, esi
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_60105c
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0134h
je short loc_601056
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0135h
jne short loc_60105c
loc_601056:
mov eax, esi
pop esi
ret 4
loc_60105c:
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
