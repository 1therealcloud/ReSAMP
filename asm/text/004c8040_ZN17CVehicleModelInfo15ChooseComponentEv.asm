.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15ChooseComponentii:near
extern _Z33GetListOfComponentsNotUsedByRulesjiPi:near
extern _ZN17CVehicleModelInfo13ms_compsToUseE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern __ftol2:near
extern _rand:near
extern random:near
extern unk_858b14:byte
extern unk_858b3c:byte
public _ZN17CVehicleModelInfo15ChooseComponentEv
public loc_4c8063
public loc_4c809e
public loc_4c80b7
public loc_4c810e
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo15ChooseComponentEv:
mov al, byte ptr ds:[_ZN17CVehicleModelInfo13ms_compsToUseE]
sub esp, 01Ch
push ebx
or ebx, 0FFFFFFFFh
cmp al, 0FEh
push esi
mov esi, ecx
je short loc_4c8063
pop esi
movsx eax, al
mov byte ptr ds:[_ZN17CVehicleModelInfo13ms_compsToUseE], 0FEh
pop ebx
add esp, 01Ch
ret
loc_4c8063:
mov ecx, dword ptr [esi + 054h]
mov eax, ecx
shr eax, 0Ch
and eax, 0Fh
push edi
je short loc_4c80b7
mov edx, eax
sub edx, 2
jne short loc_4c809e
mov di, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
cmp di, 010h
je short loc_4c809e
mov dx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
cmp dx, 010h
je short loc_4c809e
cmp di, 8
je short loc_4c809e
cmp dx, 8
jne short loc_4c80b7
loc_4c809e:
and ecx, 0FFFh
push ecx
push eax
call near ptr _Z15ChooseComponentii
add esp, 8
pop edi
pop esi
mov ebx, eax
pop ebx
add esp, 01Ch
ret
loc_4c80b7:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b3c]
call near ptr __ftol2
cmp eax, 2
jge short loc_4c810e
mov ecx, dword ptr [esi + 05Ch]
movsx edx, byte ptr [ecx + 030Ch]
lea eax, [esp + 010h]
push eax
mov eax, dword ptr [esi + 054h]
push edx
push eax
call near ptr _Z33GetListOfComponentsNotUsedByRulesjiPi
add esp, 0Ch
test eax, eax
je short loc_4c810e
push eax
push 0
call near ptr random
mov ebx, dword ptr [esp + eax*4 + 018h]
add esp, 8
loc_4c810e:
pop edi
pop esi
mov eax, ebx
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
