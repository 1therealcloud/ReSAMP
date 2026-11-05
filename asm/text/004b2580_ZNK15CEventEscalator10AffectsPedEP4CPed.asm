.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_ESCALATORSTEP:byte
extern MI_ESCALATORSTEP8:byte
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZNK15CEventEscalator10AffectsPedEP4CPed
public loc_4b259b
public loc_4b25a1
public loc_4b25c5
public loc_4b25ce
.text segment byte public use32 'CODE'
_ZNK15CEventEscalator10AffectsPedEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b259b
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b25a1
loc_4b259b:
xor al, al
pop esi
ret 4
loc_4b25a1:
mov eax, dword ptr [esi + 0584h]
test eax, eax
je short loc_4b25ce
movsx eax, word ptr [eax + 022h]
movzx ecx, word ptr ds:[MI_ESCALATORSTEP]
cmp eax, ecx
je short loc_4b25c5
movzx edx, word ptr ds:[MI_ESCALATORSTEP8]
cmp eax, edx
jne short loc_4b25ce
loc_4b25c5:
mov eax, 1
pop esi
ret 4
loc_4b25ce:
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
