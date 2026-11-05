.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
public _ZN20CTaskComplexCopInCar13MakeAbortableEP4CPediPK6CEvent
public loc_68c9d0
public loc_68c9d9
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCopInCar13MakeAbortableEP4CPediPK6CEvent:
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 8]
test ecx, ecx
je near ptr loc_68c9d9
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx]
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 01Ch]
push esi
push edx
push ebp
call dword ptr [eax + 018h]
mov bl, al
test bl, bl
je short loc_68c9d0
test esi, esi
je short loc_68c9d0
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_68c9d0
mov al, byte ptr [esi + 040h]
test al, al
je short loc_68c9d0
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_68c9d0
mov eax, dword ptr [ebp + 046Ch]
test ah, 1
je short loc_68c9d0
mov ecx, dword ptr [edi + 0Ch]
cmp dword ptr [ebp + 058Ch], ecx
jne short loc_68c9d0
test ecx, ecx
je short loc_68c9d0
push ebp
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_68c9d0
mov eax, dword ptr [edi + 0Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 020h
mov byte ptr [eax + 036h], cl
mov edx, dword ptr [edi + 0Ch]
mov byte ptr [edx + 03BAh], 0
mov eax, dword ptr [edi + 0Ch]
mov byte ptr [eax + 03D0h], 0
loc_68c9d0:
pop esi
pop ebp
mov al, bl
pop ebx
pop edi
ret 0Ch
loc_68c9d9:
mov al, 1
pop edi
ret 0Ch
db 090h
.text ends
end
