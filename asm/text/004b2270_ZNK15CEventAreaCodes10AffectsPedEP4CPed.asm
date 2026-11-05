.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZNK4CPed7IsAliveEv:near
public _ZNK15CEventAreaCodes10AffectsPedEP4CPed
public loc_4b2280
public loc_4b22c1
public loc_4b22de
public loc_4b22e6
public loc_4b2305
public loc_4b232d
public loc_4b233f
.text segment byte public use32 'CODE'
_ZNK15CEventAreaCodes10AffectsPedEP4CPed:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
jne short loc_4b2280
xor al, al
pop ebx
ret 4
loc_4b2280:
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 047Ch]
push 03E8h
lea ecx, [eax + 4]
xor esi, esi
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_4b22c1
mov esi, dword ptr [eax + 010h]
cmp esi, dword ptr [ebx + 0Ch]
je short loc_4b22c1
mov eax, dword ptr [edi + 047Ch]
push 044Dh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_4b22c1
mov esi, dword ptr [eax + 010h]
loc_4b22c1:
mov eax, dword ptr [ebx + 0Ch]
cmp esi, eax
jne short loc_4b233f
mov eax, dword ptr [eax + 047Ch]
push 03A4h
mov ecx, eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_4b22e6
loc_4b22de:
pop edi
pop esi
mov al, 1
pop ebx
ret 4
loc_4b22e6:
mov ecx, dword ptr [edi + 0584h]
test ecx, ecx
je short loc_4b2305
mov eax, dword ptr [ebx + 0Ch]
mov eax, dword ptr [eax + 0584h]
test eax, eax
je short loc_4b2305
mov cl, byte ptr [ecx + 02Fh]
cmp cl, byte ptr [eax + 02Fh]
je short loc_4b233f
loc_4b2305:
mov ecx, dword ptr [ebx + 0Ch]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b233f
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b233f
mov eax, dword ptr [edi + 0584h]
test eax, eax
mov cl, 0Dh
je short loc_4b232d
cmp byte ptr [eax + 02Fh], cl
je short loc_4b233f
loc_4b232d:
mov edx, dword ptr [ebx + 0Ch]
mov eax, dword ptr [edx + 0584h]
test eax, eax
je short loc_4b22de
cmp byte ptr [eax + 02Fh], cl
jne short loc_4b22de
loc_4b233f:
pop edi
pop esi
xor al, al
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
