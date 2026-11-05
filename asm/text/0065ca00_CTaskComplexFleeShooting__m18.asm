.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public CTaskComplexFleeShooting__m18
public loc_65ca40
.text segment byte public use32 'CODE'
CTaskComplexFleeShooting__m18:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 047Ch]
mov ebx, ecx
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ebp, dword ptr [esp + 01Ch]
mov esi, eax
test esi, esi
je short loc_65ca40
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 03F9h
jne short loc_65ca40
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esi]
push ebp
push eax
push edi
mov ecx, esi
call dword ptr [edx + 018h]
loc_65ca40:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push ebp
push eax
push edi
call dword ptr [edx + 018h]
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
