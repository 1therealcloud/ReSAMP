.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
public _ZN4CPad20GetDisplayVitalStatsEP4CPed
public loc_5408c7
public loc_5408ce
public loc_540917
public loc_540919
public loc_54093f
.text segment byte public use32 'CODE'
_ZN4CPad20GetDisplayVitalStatsEP4CPed:
push edi
mov edi, ecx
cmp word ptr [edi + 010Eh], 0
jne short loc_5408c7
mov al, byte ptr [edi + 011Fh]
test al, al
je short loc_5408ce
loc_5408c7:
xor ax, ax
pop edi
ret 4
loc_5408ce:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
xor bl, bl
test esi, esi
je short loc_540919
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
jne short loc_540917
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_540919
mov esi, dword ptr [esi + 047Ch]
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
jne short loc_540919
loc_540917:
mov bl, 1
loc_540919:
movzx eax, word ptr [edi + 010Ah]
test eax, eax
jl short loc_54093f
cmp eax, 3
jg short loc_54093f
test bl, bl
jne short loc_54093f
cmp word ptr [edi + 8], 0
pop esi
setne al
pop ebx
movzx ax, al
pop edi
ret 4
loc_54093f:
pop esi
pop ebx
xor ax, ax
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
