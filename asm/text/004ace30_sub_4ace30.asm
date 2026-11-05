.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
public sub_4ace30
public loc_4ace4c
public loc_4ace52
public loc_4ace71
.text segment byte public use32 'CODE'
sub_4ace30:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne short loc_4ace4c
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4ace4c
test byte ptr [eax + 040h], 020h
je short loc_4ace52
loc_4ace4c:
xor al, al
pop esi
ret 4
loc_4ace52:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4ace71
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4ace71
mov eax, 1
pop esi
ret 4
loc_4ace71:
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
