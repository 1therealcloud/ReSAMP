.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_:near
extern _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CMessages10AddMessageEPKcPtjtb:near
extern _ZN9CMessages13ClearMessagesEh:near
extern aPros_04:byte
extern aPros_06:byte
extern aPros_09:byte
extern aTaskprozzy:byte
extern g_ikChainMan:byte
extern unk_96918a:byte
public _ZN29CTaskComplexProstituteSolicit17CreateNextSubTaskEP4CPed
public loc_66678e
public loc_6667a6
public loc_66681b
public loc_666849
public loc_66684c
public loc_666874
public loc_6668e9
public loc_6668fe
public loc_666913
public loc_666928
public loc_666987
public loc_6669c3
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicit17CreateNextSubTaskEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_66678e
pop esi
ret 4
loc_66678e:
push ebx
push edi
mov edi, dword ptr [esp + 010h]
push eax
push edi
call near ptr _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_
add esp, 8
test al, al
jne short loc_6667a6
or byte ptr [esi + 02Ch], 4
loc_6667a6:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
xor ebx, ebx
call dword ptr [eax + 010h]
cmp eax, 02D5h
jg near ptr loc_666928
je near ptr loc_666913
sub eax, 0CBh
je near ptr loc_666874
sub eax, 01F1h
je short loc_66681b
sub eax, 4
jne near ptr loc_6669c3
mov ecx, dword ptr [esi + 0Ch]
push ebx
push 3
push 01F4h
push 03E800000h
push ebx
push ebx
push -1
push 09C4h
push ecx
push edi
push offset aTaskprozzy
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push edi
push 0516h
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
mov ebx, eax
pop ebx
pop esi
ret 4
loc_66681b:
push 0
push 0
push 0
push 03F800000h
push 0
push 0C5h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_666849
lea eax, [ecx + 030h]
jmp short loc_66684c
loc_666849:
add eax, 4
loc_66684c:
mov edx, dword ptr [eax]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 8], eax
push 02D5h
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
mov ebx, eax
pop ebx
pop esi
ret 4
loc_666874:
test byte ptr [esi + 02Dh], 4
je short loc_6668e9
mov al, byte ptr ds:[unk_96918a]
test al, al
jne short loc_6668fe
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
cmp dword ptr [eax + 0B8h], 014h
jge short loc_6668fe
push 0
call near ptr _ZN9CMessages13ClearMessagesEh
add esp, 4
push offset aPros_06
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 07D0h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push offset aPros_09
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 0BB8h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
loc_6668e9:
push edi
push 0516h
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
mov ebx, eax
pop ebx
pop esi
ret 4
loc_6668fe:
push edi
push 02BCh
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
mov ebx, eax
pop ebx
pop esi
ret 4
loc_666913:
push edi
push 02C0h
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
mov ebx, eax
pop ebx
pop esi
ret 4
loc_666928:
sub eax, 038Bh
je short loc_666987
sub eax, 0Dh
jne near ptr loc_6669c3
push 0
push 0
push 0
push 03F800000h
push 0
push 0C0h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
push offset aPros_04
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 01388h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push edi
push 0CBh
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
mov ebx, eax
pop ebx
pop esi
ret 4
loc_666987:
mov ecx, dword ptr [esi + 0Ch]
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
push -1
push 01388h
push ecx
push edi
push offset aTaskprozzy
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push edi
push 0398h
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
mov ebx, eax
loc_6669c3:
pop edi
mov eax, ebx
pop ebx
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
