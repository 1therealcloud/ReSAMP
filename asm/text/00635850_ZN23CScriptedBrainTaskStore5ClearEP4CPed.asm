.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_c188f0:byte
extern unk_c188fc:byte
extern unk_c18bf0:byte
public _ZN23CScriptedBrainTaskStore5ClearEP4CPed
public loc_635860
public loc_635871
public loc_635886
public loc_6358ac
.text segment byte public use32 'CODE'
_ZN23CScriptedBrainTaskStore5ClearEP4CPed:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset unk_c188f0
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_635860:
cmp edx, dword ptr [eax]
je short loc_635871
add eax, 010h
inc ecx
cmp eax, offset unk_c18bf0
jl short loc_635860
pop esi
ret
loc_635871:
shl ecx, 4
mov esi, ecx
mov ecx, dword ptr [esi + unk_c188fc]
test ecx, ecx
je short loc_635886
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_635886:
mov ecx, dword ptr [esi + unk_c188f0]
test ecx, ecx
mov dword ptr [esi + unk_c188fc], 0
lea esi, [esi + unk_c188f0]
je short loc_6358ac
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_6358ac:
pop esi
ret
db 090h,090h
.text ends
end
