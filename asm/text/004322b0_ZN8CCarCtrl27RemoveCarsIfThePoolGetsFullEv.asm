.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZNK8CVehicle12CanBeDeletedEv:near
extern apCarsToKeep:byte
extern dummy_6F4000:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN8CCarCtrl27RemoveCarsIfThePoolGetsFullEv
public loc_4322e0
public loc_4322e7
public loc_4322ec
public loc_432320
public loc_432350
public loc_432395
public loc_4323a3
public loc_4323a8
public loc_4323e5
public loc_4323e7
public loc_43240b
public loc_43240e
.text segment byte public use32 'CODE'
_ZN8CCarCtrl27RemoveCarsIfThePoolGetsFullEv:
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and eax, 7
sub esp, 8
cmp al, 3
jne near ptr loc_43240e
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ecx, dword ptr [ebx + 8]
push esi
xor edx, edx
xor eax, eax
test ecx, ecx
push edi
jle short loc_4322ec
mov esi, dword ptr [ebx + 4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4322e0:
test byte ptr [esi + eax*1], 080h
jne short loc_4322e7
inc edx
loc_4322e7:
inc eax
cmp eax, ecx
jl short loc_4322e0
loc_4322ec:
mov eax, ecx
sub eax, edx
cmp eax, 8
jge near ptr loc_43240b
mov edi, ecx
test edi, edi
mov dword ptr [esp + 010h], 04B189680h
mov dword ptr [esp + 0Ch], 0
je near ptr loc_43240b
push ebp
mov ebp, edi
imul ebp, ebp, 0A18h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_432320:
mov ecx, dword ptr [ebx + 4]
mov al, byte ptr [edi + ecx*1 - 1]
dec edi
sub ebp, 0A18h
test al, al
js near ptr loc_4323e7
mov esi, dword ptr [ebx]
add esi, ebp
je near ptr loc_4323e7
xor eax, eax
jmp short loc_432350
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
jmp short loc_432350
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_432350:
movsx edx, ax
cmp dword ptr [edx*4 + apCarsToKeep], esi
je near ptr loc_4323e7
inc eax
db 066h,03Dh,02h,00h ; cmp ax, 2
jl short loc_432350
test byte ptr [esi + 0428h], 8
jne short loc_4323e7
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
je short loc_4323e7
push esi
call near ptr dummy_6F4000
add esp, 4
test al, al
jne short loc_4323e7
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_432395
lea ecx, [esi + 4]
loc_432395:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_4323a3
add eax, 030h
jmp short loc_4323a8
loc_4323a3:
mov eax, offset unk_b6f02c
loc_4323a8:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_4323e5
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], esi
jmp short loc_4323e7
loc_4323e5:
fstp st(0)
loc_4323e7:
test edi, edi
jne near ptr loc_432320
mov eax, dword ptr [esp + 010h]
test eax, eax
pop ebp
je short loc_43240b
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
add esp, 4
push 1
call dword ptr [eax]
loc_43240b:
pop edi
pop esi
pop ebx
loc_43240e:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
