.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZNK16CPedIntelligence14GetTaskJetPackEv
public loc_60113e
.text segment byte public use32 'CODE'
_ZNK16CPedIntelligence14GetTaskJetPackEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_60113e
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_60113e
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0517h
jne short loc_60113e
mov eax, esi
pop esi
ret
loc_60113e:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
