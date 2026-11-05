.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFire10ExtinguishEv:near
public _ZN12CFireManager15ExtinguishPointE7CVectorf
public loc_539460
public loc_5394af
.text segment byte public use32 'CODE'
_ZN12CFireManager15ExtinguishPointE7CVectorf:
push esi
push edi
mov esi, ecx
mov edi, 03Ch
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_539460:
mov cl, byte ptr [esi]
test cl, 1
je short loc_5394af
fld dword ptr [esp + 014h]
fsub dword ptr [esi + 0Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [esi + 8]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esi + 4]
fld st(1)
fmul st(0), st(2)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_5394af
and cl, 0FDh
mov byte ptr [esi], cl
mov ecx, esi
call near ptr _ZN5CFire10ExtinguishEv
loc_5394af:
add esi, 028h
dec edi
jne short loc_539460
pop edi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
