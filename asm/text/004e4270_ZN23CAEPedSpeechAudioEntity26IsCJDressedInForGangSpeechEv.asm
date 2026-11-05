.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic22FindCityClosestToPointE7CVector:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aBandblack3:byte
extern aBandblue3:byte
extern aBandgang:byte
extern aBandgang3:byte
extern aBandred3:byte
extern aCapgang:byte
extern aCapgangback:byte
extern aCapgangover:byte
extern aCapgangside:byte
extern aCapgangup:byte
extern aDenimsgang:byte
extern aHockey:byte
extern aHoodyagreen:byte
extern aShirtbgang:byte
extern aTracktrgang:byte
public _ZN23CAEPedSpeechAudioEntity26IsCJDressedInForGangSpeechEv
public loc_4e4282
public loc_4e4289
public loc_4e42aa
public loc_4e42ad
public loc_4e42e0
public loc_4e42e7
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity26IsCJDressedInForGangSpeechEv:
push ebx
push ebp
push esi
push edi
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
jne short loc_4e4289
loc_4e4282:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
ret
loc_4e4289:
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 028h]
mov ebx, dword ptr [ecx + 030h]
mov esi, dword ptr [ecx + 068h]
mov ebp, dword ptr [ecx + 064h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e42aa
lea eax, [ecx + 030h]
jmp short loc_4e42ad
loc_4e42aa:
add eax, 4
loc_4e42ad:
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN10CGameLogic22FindCityClosestToPointE7CVector
add esp, 0Ch
cmp eax, 1
jne short loc_4e4282
push offset aHoodyagreen
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp edi, eax
jne short loc_4e42e7
loc_4e42e0:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
ret
loc_4e42e7:
push offset aShirtbgang
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp edi, eax
je short loc_4e42e0
push offset aTracktrgang
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp ebx, eax
je short loc_4e42e0
push offset aDenimsgang
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp ebx, eax
je short loc_4e42e0
push offset aBandgang
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je short loc_4e42e0
push offset aHockey
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je short loc_4e42e0
push offset aCapgang
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je short loc_4e42e0
push offset aCapgangback
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je short loc_4e42e0
push offset aCapgangside
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je near ptr loc_4e42e0
push offset aCapgangover
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je near ptr loc_4e42e0
push offset aCapgangup
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je near ptr loc_4e42e0
push offset aBandred3
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp ebp, eax
je near ptr loc_4e42e0
push offset aBandblue3
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp ebp, eax
je near ptr loc_4e42e0
push offset aBandgang3
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp ebp, eax
je near ptr loc_4e42e0
push offset aBandblack3
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
pop edi
pop esi
cmp ebp, eax
pop ebp
sete al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
