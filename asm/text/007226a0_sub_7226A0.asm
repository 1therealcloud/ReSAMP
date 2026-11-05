.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public _sub_7226A0
public loc_7226c9
.text segment byte public use32 'CODE'
_sub_7226A0:
push esi
mov esi, ecx
fld dword ptr [esi + 030h]
call near ptr __ftol2
cmp word ptr [esi + 084h], ax
jne short loc_7226c9
fld dword ptr [esi + 034h]
call near ptr __ftol2
cmp word ptr [esi + 086h], ax
jne short loc_7226c9
mov al, 1
pop esi
ret
loc_7226c9:
xor al, al
pop esi
ret
db 090h,090h,090h
.text ends
end
