.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern __ftol2:near
extern _rand:near
extern aDrivecar:byte
extern g_ikChainMan:byte
extern random:near
extern unk_858628:byte
extern unk_858b14:byte
public _ZN19CTaskSimpleCarDrive9TriggerIKEP4CPed
public loc_63c549
public loc_63c5bb
public loc_63c5c4
public loc_63c622
public loc_63c623
public loc_63c633
public loc_63c634
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDrive9TriggerIKEP4CPed:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 8]
test eax, eax
je near ptr loc_63c634
mov al, byte ptr [eax + 03BAh]
cmp al, 2
push esi
je near ptr loc_63c5c4
cmp al, 3
je near ptr loc_63c5c4
cmp al, 4
je near ptr loc_63c5c4
cmp al, 5
je near ptr loc_63c5c4
cmp al, 6
je near ptr loc_63c5c4
cmp al, 0Fh
je short loc_63c549
cmp al, 010h
jne near ptr loc_63c633
loc_63c549:
mov esi, dword ptr [esp + 0Ch]
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne near ptr loc_63c633
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 5
jge near ptr loc_63c633
mov eax, dword ptr [edi + 8]
mov eax, dword ptr [eax + 041Ch]
test eax, eax
je near ptr loc_63c633
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_63c633
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
je short loc_63c5bb
push 5
push 0BB8h
push ecx
jmp short loc_63c623
loc_63c5bb:
push -1
push 0BB8h
jmp short loc_63c622
loc_63c5c4:
mov esi, dword ptr [esp + 0Ch]
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne short loc_63c633
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 5
jge short loc_63c633
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
push 5
push 0BB8h
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
loc_63c622:
push eax
loc_63c623:
push esi
mov ecx, offset g_ikChainMan
push offset aDrivecar
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_63c633:
pop esi
loc_63c634:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
