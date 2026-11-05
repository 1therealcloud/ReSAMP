.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed:near
public _ZN20CTaskComplexCarDrive17CreateNextSubTaskEP4CPed
public loc_644e4d
public loc_644e61
public loc_644e7a
public loc_644e8f
public loc_644ea8
public loc_644ebd
public loc_644ec3
public loc_644eea
public loc_644ef4
public loc_644f11
public loc_644f2a
public loc_644f53
public loc_644f76
public loc_644f92
public loc_644f9f
public loc_644fd8
public loc_644fe8
public loc_644fed
public loc_644ffb
public loc_645004
public loc_645024
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCarDrive17CreateNextSubTaskEP4CPed:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
add eax, 0FFFFFD44h
cmp eax, 0DAh
db 0Fh,087h,0BCh,01h,00h,00h ; ja 0x644ffb
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x645024]
dd offset loc_645024
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x645004]
dd offset loc_645004
loc_644e4d:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644e61:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_644e7a
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
jne short loc_644ea8
loc_644e7a:
push eax
push 02CDh
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644e8f:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_644ebd
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_644ebd
loc_644ea8:
push eax
push 02C5h
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644ebd:
push eax
jmp near ptr loc_644fed
loc_644ec3:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov al, byte ptr [esi + 01Ch]
jne short loc_644ef4
test al, al
je short loc_644eea
mov ecx, dword ptr [esp + 010h]
push ecx
push 02CDh
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644eea:
mov edx, dword ptr [esp + 010h]
push edx
jmp near ptr loc_644fed
loc_644ef4:
test al, al
je short loc_644f11
mov eax, dword ptr [esp + 010h]
push eax
push 02BDh
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644f11:
mov ecx, dword ptr [esp + 010h]
push ecx
push 02BCh
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644f2a:
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 046Ch]
test ah, 1
je short loc_644f76
mov eax, dword ptr [ebx + 058Ch]
test eax, eax
je short loc_644f76
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea edi, [esi + 0Ch]
je short loc_644f53
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_644f53:
mov ecx, dword ptr [ebx + 058Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push ebx
push 02C5h
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644f76:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, esi
push ebx
jl short loc_644f92
push 0340h
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644f92:
mov edx, dword ptr [esi]
call dword ptr [edx + 030h]
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644f9f:
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [edi + 058Ch]
test ecx, ecx
je short loc_644fd8
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_644fd8
lea eax, [esi + 0Ch]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push edi
push 02C5h
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644fd8:
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 030h]
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_644fe8:
mov ecx, dword ptr [esp + 010h]
push ecx
loc_644fed:
push 0516h
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
loc_644ffb:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
nop
loc_645004:
dd offset loc_644e8f
dd offset loc_644e61
dd offset loc_644e4d
dd offset loc_644ec3
dd offset loc_644f2a
dd offset loc_644f9f
dd offset loc_644fe8
dd offset loc_644ffb
loc_645024:
db 00h,01h,07h,07h,07h,07h,07h,07h,07h,02h,07h,07h,07h,07h,03h,07h
db 07h,04h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,05h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,06h,090h
.text ends
end
