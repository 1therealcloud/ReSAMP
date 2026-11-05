.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEntryExit13ms_spawnPointE:byte
extern _ZN4CPed29GetEntityThatThisPedIsHoldingEv:near
extern g_interiorMan:byte
extern sub_598360:near
extern sub_598390:near
public sub_43e990
public loc_43e9d8
public loc_43e9ea
public loc_43e9f0
public loc_43e9fc
.text segment byte public use32 'CODE'
sub_43e990:
mov ecx, dword ptr [esp + 4]
push esi
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
mov esi, eax
test esi, esi
je short loc_43e9fc
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_43e9fc
mov eax, dword ptr [esi + 0140h]
test ah, 020h
je short loc_43e9fc
mov al, byte ptr [esi + 013Ch]
cmp al, 2
je short loc_43e9f0
cmp al, 6
je short loc_43e9f0
mov ecx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov al, byte ptr [ecx + 032h]
test al, al
mov ecx, offset g_interiorMan
jne short loc_43e9d8
push 1
jmp short loc_43e9ea
loc_43e9d8:
push esi
call near ptr sub_598360
cmp eax, -1
je short loc_43e9f0
push 0
mov ecx, offset g_interiorMan
loc_43e9ea:
push esi
call near ptr sub_598390
loc_43e9f0:
mov edx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov al, byte ptr [edx + 032h]
mov byte ptr [esi + 02Fh], al
loc_43e9fc:
pop esi
ret 4
.text ends
end
