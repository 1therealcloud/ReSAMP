.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
extern sub_5f7f40:near
public _ZNK21CEventAcquaintancePed10AffectsPedEP4CPed
public loc_4afa40
public loc_4afa4f
public loc_4afa56
.text segment byte public use32 'CODE'
_ZNK21CEventAcquaintancePed10AffectsPedEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_4afa40
xor al, al
pop esi
ret 4
loc_4afa40:
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 0730h]
test eax, eax
je short loc_4afa56
loc_4afa4f:
pop edi
xor al, al
pop esi
ret 4
loc_4afa56:
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4afa4f
mov ecx, dword ptr [esi + 014h]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4afa4f
mov eax, dword ptr [esi + 014h]
push eax
push edi
call near ptr sub_5f7f40
add esp, 8
neg al
sbb al, al
pop edi
inc al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
