.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c188f0:byte
extern unk_c188fc:byte
extern unk_c18bf0:byte
public CTaskComplexUseScriptedBrain__m28
public loc_635b71
public loc_635b82
public loc_635b8b
public loc_635baf
public loc_635bbb
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedBrain__m28:
mov edx, dword ptr [esp + 4]
push esi
push edi
mov edi, ecx
xor esi, esi
xor ecx, ecx
mov eax, offset unk_c188f0
loc_635b71:
cmp dword ptr [eax], edx
je short loc_635b82
add eax, 010h
inc ecx
cmp eax, offset unk_c18bf0
jl short loc_635b71
jmp short loc_635b8b
loc_635b82:
shl ecx, 4
mov esi, dword ptr [ecx + unk_c188fc]
loc_635b8b:
cmp esi, dword ptr [edi + 018h]
je short loc_635bbb
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push edx
call dword ptr [eax + 018h]
test al, al
je short loc_635bbb
test esi, esi
mov dword ptr [edi + 018h], esi
jne short loc_635baf
pop edi
xor eax, eax
pop esi
ret 4
loc_635baf:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
pop edi
pop esi
ret 4
loc_635bbb:
mov eax, dword ptr [edi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
