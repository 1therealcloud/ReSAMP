.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public _sub_724E10
public loc_724e35
public loc_724e3c
.text segment byte public use32 'CODE'
_sub_724E10:
push esi
mov esi, ecx
fld dword ptr [esi + 030h]
call near ptr __ftol2
cmp word ptr [esi + 084h], ax
jne short loc_724e35
fld dword ptr [esi + 034h]
call near ptr __ftol2
cmp word ptr [esi + 086h], ax
je short loc_724e3c
loc_724e35:
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 038h], eax
loc_724e3c:
pop esi
ret 4
.text ends
end
