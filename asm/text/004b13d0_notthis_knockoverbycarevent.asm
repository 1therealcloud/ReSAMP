.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
public notthis_knockoverbycarevent
public loc_4b140a
.text segment byte public use32 'CODE'
notthis_knockoverbycarevent:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 047Ch]
push edi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov ecx, esi
mov edi, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4b140a
test edi, edi
je short loc_4b140a
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 010Ch
jne short loc_4b140a
pop edi
xor al, al
pop esi
ret 4
loc_4b140a:
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
pop edi
setne al
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
