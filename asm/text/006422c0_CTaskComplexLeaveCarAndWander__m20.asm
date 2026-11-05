.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern sub_63bec0:near
extern sub_673d00:near
public CTaskComplexLeaveCarAndWander__m20
public loc_6422dd
public loc_64230e
public loc_642324
public loc_64232c
.text segment byte public use32 'CODE'
CTaskComplexLeaveCarAndWander__m20:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0C8h
je short loc_6422dd
cmp eax, 02C0h
jne short loc_64232c
loc_6422dd:
push 0516h
mov ecx, esi
call near ptr sub_63bec0
mov esi, dword ptr [esp + 010h]
mov edi, dword ptr [esi + 047Ch]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
mov ebx, eax
je short loc_64230e
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0390h
je short loc_642324
mov edi, dword ptr [esi + 047Ch]
loc_64230e:
push esi
call near ptr sub_673d00
add esp, 4
push 0
push 4
push eax
lea ecx, [edi + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_642324:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
loc_64232c:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
