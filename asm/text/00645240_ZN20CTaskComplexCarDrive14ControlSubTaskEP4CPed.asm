.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed:near
public _ZN20CTaskComplexCarDrive14ControlSubTaskEP4CPed
public loc_6452ab
public loc_6452b5
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCarDrive14ControlSubTaskEP4CPed:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 058Ch]
test eax, eax
mov esi, ecx
mov ebx, dword ptr [esi + 8]
je short loc_6452b5
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_6452b5
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 010h]
cmp eax, 02C5h
je short loc_6452ab
cmp eax, 0396h
jne short loc_6452b5
mov ecx, dword ptr [edi + 058Ch]
test ecx, ecx
je short loc_6452b5
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_6452b5
lea eax, [esi + 0Ch]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push edi
push 02C5h
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
pop edi
pop esi
mov ebx, eax
pop ebx
ret 4
loc_6452ab:
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 034h]
mov ebx, eax
loc_6452b5:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
