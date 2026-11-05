.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_c188f0:byte
extern unk_c188fc:byte
extern unk_c18bf0:byte
public _ZN23CScriptedBrainTaskStore7SetTaskEP4CPedP5CTask
public loc_635730
public loc_63573d
public loc_635775
public loc_635782
public loc_63579b
public loc_6357a4
public loc_6357b2
.text segment byte public use32 'CODE'
_ZN23CScriptedBrainTaskStore7SetTaskEP4CPedP5CTask:
mov ecx, dword ptr [esp + 4]
push esi
or eax, 0FFFFFFFFh
push edi
xor edx, edx
mov esi, offset unk_c188f0
loc_635730:
mov edi, dword ptr [esi]
test edi, edi
jne short loc_63573d
cmp eax, -1
jne short loc_63573d
mov eax, edx
loc_63573d:
cmp edi, ecx
je short loc_635782
add esi, 010h
inc edx
cmp esi, offset unk_c18bf0
jl short loc_635730
cmp eax, -1
je short loc_6357a4
shl eax, 4
mov esi, eax
lea eax, [esi + unk_c188f0]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esi + unk_c188fc]
test ecx, ecx
je short loc_635775
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_635775:
mov eax, dword ptr [esp + 010h]
pop edi
mov dword ptr [esi + unk_c188fc], eax
pop esi
ret
loc_635782:
shl edx, 4
mov ecx, dword ptr [edx + unk_c188fc]
test ecx, ecx
lea esi, [edx + unk_c188fc]
je short loc_63579b
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_63579b:
mov eax, dword ptr [esp + 010h]
pop edi
mov dword ptr [esi], eax
pop esi
ret
loc_6357a4:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_6357b2
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_6357b2:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
