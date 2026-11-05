.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPedRiS2_
public loc_632c97
public loc_632c9d
public loc_632caf
public loc_632cb7
public loc_632cca
.text segment byte public use32 'CODE'
_ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPedRiS2_:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax]
inc edx
push esi
mov dword ptr [eax], edx
mov esi, dword ptr [ecx + 030h]
test esi, esi
jne short loc_632c9d
cmp edx, 8
je short loc_632c97
mov ecx, dword ptr [ecx + edx*4 + 010h]
test ecx, ecx
je short loc_632c97
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
pop esi
ret 0Ch
loc_632c97:
xor eax, eax
pop esi
ret 0Ch
loc_632c9d:
cmp edx, 8
mov esi, dword ptr [esp + 010h]
push edi
je short loc_632caf
mov edi, dword ptr [ecx + edx*4 + 010h]
test edi, edi
jne short loc_632cb7
loc_632caf:
mov dword ptr [eax], 0
inc dword ptr [esi]
loc_632cb7:
mov edx, dword ptr [ecx + 030h]
cmp edx, 1
je short loc_632cca
cmp dword ptr [esi], edx
jne short loc_632cca
pop edi
xor eax, eax
pop esi
ret 0Ch
loc_632cca:
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + edx*4 + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
pop edi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
