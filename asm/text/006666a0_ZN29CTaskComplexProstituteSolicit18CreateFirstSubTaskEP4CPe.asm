.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_:near
extern _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN29CTaskComplexProstituteSolicit18CreateFirstSubTaskEP4CPed
public loc_6666c4
public loc_6666d9
public loc_6666dc
public loc_666740
public loc_666769
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicit18CreateFirstSubTaskEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
push edi
call near ptr _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_
add esp, 8
test al, al
jne short loc_6666c4
or byte ptr [esi + 02Ch], 4
pop edi
xor eax, eax
pop esi
ret 4
loc_6666c4:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 058Ch]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_6666d9
lea eax, [edx + 030h]
jmp short loc_6666dc
loc_6666d9:
add eax, 4
loc_6666dc:
push ebx
mov ebx, dword ptr [eax]
lea edx, [esi + 010h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [ecx + 0480h]
push -1
mov dword ptr [ecx + 0A4h], edi
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 0A4h]
add eax, 0A4h
add esp, 4
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 0480h]
mov ecx, dword ptr [eax + 0A8h]
add eax, 0A8h
cmp ecx, edi
pop ebx
je short loc_666769
test ecx, ecx
je short loc_666740
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_666740:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0480h]
mov dword ptr [ecx + 0A8h], edi
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 0480h]
mov ecx, dword ptr [eax + 0A8h]
add eax, 0A8h
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_666769:
push edi
push 038Bh
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
