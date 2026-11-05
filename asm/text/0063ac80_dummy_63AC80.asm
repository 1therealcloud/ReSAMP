.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
public dummy_63AC80
public loc_63acb8
.text segment byte public use32 'CODE'
dummy_63AC80:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 047Ch]
and eax, 0FFFFFFFEh
push 1
mov dword ptr [esi + 01Ch], eax
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_63acb8
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov edx, dword ptr [eax]
push 0
push 1
push esi
mov ecx, eax
call dword ptr [edx + 018h]
loc_63acb8:
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
