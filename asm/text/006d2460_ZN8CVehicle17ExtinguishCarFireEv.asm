.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager15SetEngineStatusEj:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZNK14CDamageManager15GetEngineStatusEv:near
extern unk_858fd8:byte
public _ZN8CVehicle17ExtinguishCarFireEv
public loc_6d2487
public loc_6d248d
public loc_6d2493
public loc_6d24b5
public loc_6d24e0
public loc_6d24eb
.text segment byte public use32 'CODE'
_ZN8CVehicle17ExtinguishCarFireEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 028h
je short loc_6d2493
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 041h
jne short loc_6d2487
fld dword ptr [esi + 04C0h]
jmp short loc_6d248d
loc_6d2487:
fld dword ptr ds:[unk_858fd8]
loc_6d248d:
fstp dword ptr [esi + 04C0h]
loc_6d2493:
mov eax, dword ptr [esi + 0490h]
test eax, eax
je short loc_6d24b5
and byte ptr [eax], 0FDh
mov ecx, dword ptr [esi + 0490h]
call near ptr _ZN5CFire10ExtinguishEv
mov dword ptr [esi + 0490h], 0
loc_6d24b5:
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne short loc_6d24eb
push edi
lea edi, [esi + 05A0h]
mov ecx, edi
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
cmp eax, 0E1h
jb short loc_6d24e0
push 0D7h
mov ecx, edi
call near ptr _ZN14CDamageManager15SetEngineStatusEj
loc_6d24e0:
mov dword ptr [esi + 08E4h], 0
pop edi
loc_6d24eb:
pop esi
ret
db 090h,090h,090h
.text ends
end
