.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed19SetPedPositionInCarEv:near
extern fZero:byte
extern sub_6513a0:near
public CTask_86EFD0__m20
public loc_648e65
public loc_648e73
public loc_648e85
.text segment byte public use32 'CODE'
CTask_86EFD0__m20:
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_648e85
mov al, byte ptr [ecx + 8]
test al, al
jne short loc_648e73
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_648e65
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_648e73
loc_648e65:
mov ecx, dword ptr [esp + 4]
call near ptr _ZN4CPed19SetPedPositionInCarEv
mov al, 1
ret 4
loc_648e73:
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ecx + 018h]
push eax
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
call near ptr sub_6513a0
loc_648e85:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
