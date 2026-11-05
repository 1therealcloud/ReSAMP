.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15ChooseComponentii:near
extern _Z15IsValidCompRulei:near
extern _Z33GetListOfComponentsNotUsedByRulesjiPi:near
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern random:near
extern unk_8a6459:byte
public _ZN17CVehicleModelInfo21ChooseSecondComponentEv
public loc_4c8143
public loc_4c817d
public loc_4c8198
public loc_4c81ed
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo21ChooseSecondComponentEv:
mov al, byte ptr ds:[unk_8a6459]
sub esp, 018h
push ebx
or ebx, 0FFFFFFFFh
cmp al, 0FEh
push esi
mov esi, ecx
je short loc_4c8143
pop esi
movsx eax, al
mov byte ptr ds:[unk_8a6459], 0FEh
pop ebx
add esp, 018h
ret
loc_4c8143:
mov eax, dword ptr [esi + 054h]
mov ecx, eax
shr ecx, 01Ch
test ecx, ecx
push edi
je short loc_4c8198
mov edx, ecx
sub edx, 2
jne short loc_4c817d
mov di, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
cmp di, 010h
je short loc_4c817d
mov dx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
cmp dx, 010h
je short loc_4c817d
cmp di, 8
je short loc_4c817d
cmp dx, 8
jne short loc_4c8198
loc_4c817d:
shr eax, 010h
and eax, 0FFFh
push eax
push ecx
call near ptr _Z15ChooseComponentii
add esp, 8
pop edi
pop esi
mov ebx, eax
pop ebx
add esp, 018h
ret
loc_4c8198:
shr eax, 0Ch
and eax, 0Fh
je short loc_4c81ed
push eax
call near ptr _Z15IsValidCompRulei
add esp, 4
test al, al
je short loc_4c81ed
push 3
push 0
call near ptr random
add esp, 8
cmp eax, 2
jge short loc_4c81ed
mov ecx, dword ptr [esi + 05Ch]
movsx edx, byte ptr [ecx + 030Ch]
lea eax, [esp + 0Ch]
push eax
mov eax, dword ptr [esi + 054h]
push edx
push eax
call near ptr _Z33GetListOfComponentsNotUsedByRulesjiPi
add esp, 0Ch
test eax, eax
je short loc_4c81ed
push eax
push 0
call near ptr random
mov ebx, dword ptr [esp + eax*4 + 014h]
add esp, 8
loc_4c81ed:
pop edi
pop esi
mov eax, ebx
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
