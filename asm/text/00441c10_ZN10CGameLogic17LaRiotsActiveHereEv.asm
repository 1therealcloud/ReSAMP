.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern gbLARiots:byte
extern unk_858f4c:byte
extern unk_859850:byte
extern unk_859854:byte
extern unk_859858:byte
extern unk_85985c:byte
extern unk_859860:byte
extern unk_859864:byte
extern unk_859868:byte
extern unk_85986c:byte
extern unk_969175:byte
public _ZN10CGameLogic17LaRiotsActiveHereEv
public loc_441ca3
public loc_441ce7
public loc_441ced
.text segment byte public use32 'CODE'
_ZN10CGameLogic17LaRiotsActiveHereEv:
sub esp, 018h
lea eax, [esp + 0Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858f4c]
add esp, 8
fnstsw ax
test ah, 041h
je near ptr loc_441ced
mov al, byte ptr ds:[unk_969175]
test al, al
jne near ptr loc_441ce7
mov al, byte ptr ds:[gbLARiots]
test al, al
je near ptr loc_441ced
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_85986c]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_441ca3
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_859868]
fnstsw ax
test ah, 5
jp short loc_441ca3
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859864]
fnstsw ax
test ah, 041h
jne short loc_441ca3
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859860]
fnstsw ax
test ah, 5
jnp short loc_441ce7
loc_441ca3:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_85985c]
fnstsw ax
test ah, 041h
jne short loc_441ced
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_859858]
fnstsw ax
test ah, 5
jp short loc_441ced
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859854]
fnstsw ax
test ah, 041h
jne short loc_441ced
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859850]
fnstsw ax
test ah, 5
jp short loc_441ced
loc_441ce7:
mov al, 1
add esp, 018h
ret
loc_441ced:
xor al, al
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
