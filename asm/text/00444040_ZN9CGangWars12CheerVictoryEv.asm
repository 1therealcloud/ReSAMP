.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN9CGangWars16pZoneToFightOverE:byte
extern aChc_0:byte
extern aEbe_0:byte
extern aEls_0:byte
extern aGan_0:byte
extern aGln_0:byte
extern aIwd_0:byte
extern aJef_0:byte
extern aLfl_0:byte
extern aLind:byte
extern aLmex:byte
extern aPls_0:byte
extern aSun_1:byte
extern strcasecmp:near
extern sub_5fb0a0:near
public _ZN9CGangWars12CheerVictoryEv
public loc_4440b0
public loc_4440e1
public loc_444112
public loc_444142
public loc_444173
public loc_4441a4
public loc_4441d4
public loc_444205
public loc_444236
public loc_444266
public loc_444297
public loc_4442c6
.text segment byte public use32 'CODE'
_ZN9CGangWars12CheerVictoryEv:
push ecx
push -1
mov dword ptr [esp + 4], 0
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
add esp, 4
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
mov ecx, dword ptr [edx + 038h]
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
call near ptr sub_5fb0a0
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
test eax, eax
fstp st(0)
je near ptr loc_4442c6
mov eax, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aChc_0
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4440b0
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D0h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_4440b0:
mov ecx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aLfl_0
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4440e1
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D1h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_4440e1:
mov edx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aEbe_0
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_444112
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D2h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_444112:
mov eax, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aEls_0
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_444142
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D3h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_444142:
mov ecx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aJef_0
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_444173
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D4h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_444173:
mov edx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aGln_0
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4441a4
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D5h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_4441a4:
mov eax, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aIwd_0
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4441d4
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D6h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_4441d4:
mov ecx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aGan_0
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_444205
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D7h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_444205:
mov edx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aLmex
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_444236
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D8h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_444236:
mov eax, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aLind
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_444266
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0D9h
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_444266:
mov ecx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aPls_0
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_444297
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0DAh
call near ptr _ZN4CPed3SayEtjfhhh
pop ecx
ret
loc_444297:
mov edx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
push offset aSun_1
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4442c6
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push eax
push eax
push 03F800000h
push eax
push 0DBh
call near ptr _ZN4CPed3SayEtjfhhh
loc_4442c6:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
