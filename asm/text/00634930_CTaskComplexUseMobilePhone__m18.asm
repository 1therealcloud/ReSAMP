.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN26CTaskComplexUseMobilePhone16RemovePhoneModelEP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK4CPed8IsPlayerEv:near
public CTaskComplexUseMobilePhone__m18
public loc_63498c
public loc_634994
public loc_6349cb
public loc_6349fa
public loc_6349fd
public loc_634a2d
.text segment byte public use32 'CODE'
CTaskComplexUseMobilePhone__m18:
mov eax, dword ptr [esp + 8]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
cmp eax, 2
mov eax, dword ptr [ecx]
push edi
jne short loc_634994
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 010h]
push edx
push 2
push edi
call dword ptr [eax + 018h]
mov bl, al
test bl, bl
je short loc_63498c
mov edx, dword ptr [edi + 0478h]
mov ecx, dword ptr [edi + 0474h]
mov eax, dword ptr [edi + 070Ch]
and edx, 0FFFFFFFDh
and ecx, 0FFBFFFFFh
cmp eax, 037h
mov dword ptr [edi + 0478h], edx
mov dword ptr [edi + 0474h], ecx
je short loc_63498c
push edi
mov ecx, esi
call near ptr _ZN26CTaskComplexUseMobilePhone16RemovePhoneModelEP4CPed
loc_63498c:
pop edi
pop esi
mov al, bl
pop ebx
ret 0Ch
loc_634994:
call dword ptr [eax + 010h]
cmp eax, 0CAh
jne short loc_6349cb
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax + 0478h]
mov ecx, dword ptr [eax + 0474h]
and edx, 0FFFFFFFDh
pop edi
and ecx, 0FFBFFFFFh
pop esi
mov dword ptr [eax + 0478h], edx
mov dword ptr [eax + 0474h], ecx
mov al, 1
pop ebx
ret 0Ch
loc_6349cb:
mov edi, dword ptr [esp + 018h]
test edi, edi
push ebp
mov ebp, dword ptr [esp + 014h]
mov bl, 1
je short loc_6349fd
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 03Ah
jne short loc_6349fa
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6349fa
pop ebp
pop edi
pop esi
mov al, bl
pop ebx
ret 0Ch
loc_6349fa:
mov byte ptr [esi + 01Ch], bl
loc_6349fd:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 018h], bl
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0643h
jne short loc_634a2d
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
push edx
push ebp
call dword ptr [eax + 018h]
loc_634a2d:
pop ebp
pop edi
pop esi
xor al, al
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
