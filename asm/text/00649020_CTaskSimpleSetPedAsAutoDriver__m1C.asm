.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
public CTaskSimpleSetPedAsAutoDriver__m1C
public loc_649074
.text segment byte public use32 'CODE'
CTaskSimpleSetPedAsAutoDriver__m1C:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 018h
mov byte ptr [eax + 036h], cl
mov edx, dword ptr [esi + 8]
mov al, 1
mov byte ptr [edx + 03BAh], al
mov ecx, dword ptr [esi + 8]
mov byte ptr [ecx + 03D0h], 0Ah
mov esi, dword ptr [esi + 8]
mov cl, byte ptr [esi + 042Dh]
add esp, 4
test cl, 2
mov cl, byte ptr [esi + 0428h]
jne short loc_649074
or cl, 010h
mov byte ptr [esi + 0428h], cl
pop esi
ret 4
loc_649074:
and cl, 0EFh
mov byte ptr [esi + 0428h], cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
