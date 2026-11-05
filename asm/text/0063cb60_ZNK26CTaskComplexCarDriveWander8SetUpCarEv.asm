.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
extern __ftol2:near
extern unk_9690cc:byte
public _ZNK26CTaskComplexCarDriveWander8SetUpCarEv
public loc_63cbe7
public loc_63cc13
.text segment byte public use32 'CODE'
_ZNK26CTaskComplexCarDriveWander8SetUpCarEv:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [eax + 03B9h]
mov byte ptr [esi + 01Dh], cl
mov dl, byte ptr [eax + 03BAh]
mov byte ptr [esi + 01Eh], dl
mov cl, byte ptr [eax + 03D0h]
mov byte ptr [esi + 01Fh], cl
mov byte ptr [esi + 020h], 1
mov cl, byte ptr ds:[unk_9690cc]
test cl, cl
jne short loc_63cbe7
push eax
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov eax, dword ptr [esi + 0Ch]
mov dl, byte ptr [eax + 036h]
and dl, 7
or dl, 018h
mov byte ptr [eax + 036h], dl
mov eax, dword ptr [esi + 0Ch]
mov byte ptr [eax + 03BAh], 1
fld dword ptr [esi + 010h]
add esp, 4
call near ptr __ftol2
mov ecx, dword ptr [esi + 0Ch]
mov byte ptr [ecx + 03D0h], al
mov eax, dword ptr [esi + 0Ch]
movzx edx, byte ptr [eax + 03D0h]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fstp dword ptr [eax + 03C8h]
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [esi + 018h]
mov byte ptr [eax + 03B9h], cl
loc_63cbe7:
mov eax, dword ptr [esi + 0Ch]
test byte ptr [eax + 042Dh], 2
mov cl, byte ptr [eax + 0428h]
jne short loc_63cc13
or cl, 010h
mov byte ptr [eax + 0428h], cl
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edx + 03ACh], eax
pop esi
pop ecx
ret
loc_63cc13:
and cl, 0EFh
mov byte ptr [eax + 0428h], cl
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 03ACh], edx
pop esi
pop ecx
ret
db 090h,090h
.text ends
end
