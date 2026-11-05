.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN7CCopPed17AddCriminalToKillEP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_68c6e0:near
extern unk_85a6e8:byte
public _ZN24CTaskComplexKillCriminal13MakeAbortableEP4CPediPK6CEvent
public loc_68db22
public loc_68db35
public loc_68db5f
public loc_68dbc1
public loc_68dbd8
public loc_68dbdb
public loc_68dbe7
public loc_68dbea
public loc_68dc18
public loc_68dc1f
public loc_68dc27
public loc_68dc3a
.text segment byte public use32 'CODE'
_ZN24CTaskComplexKillCriminal13MakeAbortableEP4CPediPK6CEvent:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
test esi, esi
push edi
mov ebp, ecx
je near ptr loc_68dc3a
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
mov edx, dword ptr [esi]
mov ebx, dword ptr [ebp + 0Ch]
mov ecx, esi
mov edi, eax
call dword ptr [edx + 028h]
cmp eax, ebx
jne short loc_68db35
test ebx, ebx
je short loc_68db35
cmp edi, 9
je short loc_68db22
cmp edi, 024h
je short loc_68db22
cmp edi, 029h
je short loc_68db22
cmp edi, 049h
je short loc_68db22
cmp edi, 01Fh
je short loc_68db22
cmp edi, 0Fh
jne near ptr loc_68dc3a
loc_68db22:
mov eax, dword ptr [esi + 4]
inc eax
pop edi
mov dword ptr [esi + 4], eax
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0Ch
ret 0Ch
loc_68db35:
cmp edi, 024h
je near ptr loc_68dc27
cmp edi, 049h
je near ptr loc_68dc27
cmp edi, 9
je short loc_68db5f
cmp edi, 029h
je short loc_68db5f
cmp edi, 01Fh
je short loc_68db5f
cmp edi, 0Fh
jne near ptr loc_68dc3a
loc_68db5f:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
test eax, eax
je near ptr loc_68dc27
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
jne near ptr loc_68dc27
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_68dc27
mov eax, dword ptr [ebp + 010h]
test eax, eax
je near ptr loc_68dc27
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
mov ecx, dword ptr [ebp + 010h]
push eax
call near ptr _ZN7CCopPed17AddCriminalToKillEP4CPed
test eax, eax
je short loc_68dc27
cmp edi, 9
je short loc_68dbc1
cmp edi, 029h
jne short loc_68dc27
loc_68dbc1:
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
je short loc_68dc18
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68dbd8
lea edx, [eax + 030h]
jmp short loc_68dbdb
loc_68dbd8:
add edx, 4
loc_68dbdb:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_68dbe7
add eax, 030h
jmp short loc_68dbea
loc_68dbe7:
lea eax, [ecx + 4]
loc_68dbea:
push edx
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 010h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_85a6e8]
fnstsw ax
test ah, 5
jp short loc_68dc27
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
jmp short loc_68dc1f
loc_68dc18:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
loc_68dc1f:
mov ecx, ebp
push eax
call near ptr sub_68c6e0
loc_68dc27:
mov eax, dword ptr [esi + 4]
inc eax
pop edi
mov dword ptr [esi + 4], eax
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0Ch
ret 0Ch
loc_68dc3a:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx]
push esi
push eax
mov eax, dword ptr [esp + 028h]
push eax
call dword ptr [edx + 018h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
