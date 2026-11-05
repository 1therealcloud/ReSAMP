.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWander17CreateNextSubTaskEP4CPed:near
extern _ZN18CTaskComplexWander18CreateFirstSubTaskEP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN21CTaskComplexWanderCop17CreateNextSubTaskEP4CPed
public loc_67487c
public loc_67488d
public loc_6748c1
public loc_6748ce
public loc_6748f5
public loc_674907
.text segment byte public use32 'CODE'
_ZN21CTaskComplexWanderCop17CreateNextSubTaskEP4CPed:
push ebx
mov ebx, dword ptr [esp + 8]
cmp dword ptr [ebx + 0598h], 6
push esi
mov esi, ecx
je short loc_67487c
push ebx
call near ptr _ZN18CTaskComplexWander17CreateNextSubTaskEP4CPed
pop esi
pop ebx
ret 4
loc_67487c:
mov al, byte ptr [ebx + 079Ch]
test al, al
je short loc_67488d
pop esi
xor eax, eax
pop ebx
ret 4
loc_67488d:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 044Fh
jne short loc_6748ce
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 044h], ecx
mov dword ptr [esi + 048h], 0BB8h
mov byte ptr [esi + 04Ch], 1
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
je short loc_6748c1
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
pop esi
pop ebx
ret 4
loc_6748c1:
push ebx
mov ecx, esi
call near ptr _ZN18CTaskComplexWander18CreateFirstSubTaskEP4CPed
pop esi
pop ebx
ret 4
loc_6748ce:
push edi
mov edi, dword ptr [esi + 028h]
test edi, edi
je short loc_6748f5
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push ebp
call dword ptr [eax + 010h]
mov edx, dword ptr [edi]
mov ecx, edi
mov ebp, eax
call dword ptr [edx + 010h]
cmp ebp, eax
pop ebp
jne short loc_6748f5
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
loc_6748f5:
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
je short loc_674907
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
pop edi
pop esi
pop ebx
ret 4
loc_674907:
push ebx
mov ecx, esi
call near ptr _ZN18CTaskComplexWander17CreateNextSubTaskEP4CPed
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
