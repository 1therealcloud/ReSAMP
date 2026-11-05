.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEntryExit13ms_spawnPointE:byte
extern _ZN11CPopulation16PopulateInteriorEi7CVector:near
extern _ZN11CPopulation16bInPoliceStationE:byte
extern _ZN11CPopulation20CreateWaitingCoppersE7CVectorf:near
extern _ZN11CPopulation25NumberOfPedsInUseInteriorE:byte
extern _ZN5CGame8currAreaE:byte
extern aPolice1:byte
extern aPolice2:byte
extern aPolice3:byte
extern aPolice4:byte
extern strcasecmp:near
extern unk_8595ec:byte
public _ZN10CEntryExit19GenerateAmbientPedsERK7CVector
public loc_43e904
public loc_43e94c
public loc_43e953
public loc_43e960
public loc_43e964
.text segment byte public use32 'CODE'
_ZN10CEntryExit19GenerateAmbientPedsERK7CVector:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
push esi
mov esi, ecx
mov byte ptr ds:[_ZN11CPopulation16bInPoliceStationE], 0
jne short loc_43e904
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[_ZN11CPopulation25NumberOfPedsInUseInteriorE], 0
fld dword ptr [eax + 02Ch]
mov eax, dword ptr [ecx]
fmul dword ptr ds:[unk_8595ec]
sub esp, 010h
mov edx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN11CPopulation20CreateWaitingCoppersE7CVectorf
add esp, 010h
pop esi
ret 4
loc_43e904:
push esi
push offset aPolice1
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_43e94c
push esi
push offset aPolice2
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_43e94c
push esi
push offset aPolice3
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_43e94c
push esi
push offset aPolice4
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_43e953
loc_43e94c:
mov byte ptr ds:[_ZN11CPopulation16bInPoliceStationE], 1
loc_43e953:
mov eax, dword ptr [esi + 038h]
test eax, eax
je short loc_43e960
movsx eax, byte ptr [eax + 036h]
jmp short loc_43e964
loc_43e960:
movsx eax, byte ptr [esi + 036h]
loc_43e964:
mov edx, dword ptr [esp + 8]
mov dword ptr ds:[_ZN11CPopulation25NumberOfPedsInUseInteriorE], eax
mov esi, dword ptr [edx]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], esi
push eax
mov dword ptr [ecx + 8], edx
call near ptr _ZN11CPopulation16PopulateInteriorEi7CVector
add esp, 010h
pop esi
ret 4
db 090h
.text ends
end
