.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager13GetActiveTaskEv:near
public sub_66af60
public loc_66afc4
.text segment byte public use32 'CODE'
sub_66af60:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, dword ptr [ebx + 047Ch]
push esi
push edi
mov edi, ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov esi, eax
test esi, esi
je short loc_66afc4
mov eax, dword ptr [esi]
push ebp
mov ecx, esi
call dword ptr [eax + 010h]
mov edx, dword ptr [edi]
mov ecx, edi
mov ebp, eax
call dword ptr [edx + 010h]
cmp ebp, eax
pop ebp
jne short loc_66afc4
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 02Ch]
mov edx, dword ptr [edi]
mov ecx, edi
mov esi, eax
call dword ptr [edx + 02Ch]
cmp esi, eax
jne short loc_66afc4
mov eax, dword ptr [ebx + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 0186A0h
mov dword ptr [eax + 034h], ecx
loc_66afc4:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
