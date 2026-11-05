.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPedGeometryAnalyser7IsInAirERK4CPed:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
public _ZNK11CEventInAir10AffectsPedEP4CPed
public loc_4b0c42
public loc_4b0c49
public loc_4b0c69
.text segment byte public use32 'CODE'
_ZNK11CEventInAir10AffectsPedEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov esi, eax
test esi, esi
je short loc_4b0c49
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 06Ch
je short loc_4b0c42
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0201h
je short loc_4b0c42
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0F0h
jne short loc_4b0c49
loc_4b0c42:
pop edi
xor al, al
pop esi
ret 4
loc_4b0c49:
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_4b0c69
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0CFh
je short loc_4b0c42
loc_4b0c69:
mov eax, dword ptr [edi + 0DCh]
test eax, eax
jne short loc_4b0c42
test byte ptr [edi + 01Ch], 1
je short loc_4b0c42
mov eax, dword ptr [edi + 0FCh]
test eax, eax
jne short loc_4b0c42
push edi
call near ptr _ZN20CPedGeometryAnalyser7IsInAirERK4CPed
add esp, 4
test al, al
je short loc_4b0c42
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
pop edi
setne al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
