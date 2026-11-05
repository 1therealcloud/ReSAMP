.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager15SetEngineStatusEj:near
extern _ZNK14CDamageManager15GetEngineStatusEv:near
extern unk_858fd8:byte
public _ZN8CGarages20StopCarFromBlowingUpEP11CAutomobile
public loc_4488b9
public loc_4488bf
public loc_4488e9
.text segment byte public use32 'CODE'
_ZN8CGarages20StopCarFromBlowingUpEP11CAutomobile:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 04C0h]
mov dword ptr [ecx + 08E4h], 0
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 041h
jne short loc_4488b9
fld dword ptr [ecx + 04C0h]
jmp short loc_4488bf
loc_4488b9:
fld dword ptr ds:[unk_858fd8]
loc_4488bf:
push esi
fstp dword ptr [ecx + 04C0h]
lea esi, [ecx + 05A0h]
mov ecx, esi
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
cmp eax, 0113h
jae short loc_4488e9
mov eax, 0113h
push eax
mov ecx, esi
call near ptr _ZN14CDamageManager15SetEngineStatusEj
pop esi
ret
loc_4488e9:
mov ecx, esi
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
push eax
mov ecx, esi
call near ptr _ZN14CDamageManager15SetEngineStatusEj
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
