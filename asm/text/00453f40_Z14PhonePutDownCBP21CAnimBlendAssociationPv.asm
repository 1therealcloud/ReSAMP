.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern unk_858b8c:byte
public _Z14PhonePutDownCBP21CAnimBlendAssociationPv
public loc_453f80
public loc_453f90
.text segment byte public use32 'CODE'
_Z14PhonePutDownCBP21CAnimBlendAssociationPv:
push esi
mov esi, dword ptr [esp + 8]
or byte ptr [esi + 02Eh], 4
push 0
mov dword ptr [esi + 01Ch], 0C47A0000h
call near ptr _ZN4CPad6GetPadEi
and byte ptr [eax + 010Eh], 0BFh
fld dword ptr [esi + 018h]
mov ecx, dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858b8c]
add esp, 4
pop esi
fnstsw ax
test ah, 041h
jne short loc_453f80
or dword ptr [ecx + 046Ch], 04000h
loc_453f80:
cmp dword ptr [ecx + 0530h], 013h
jne short loc_453f90
push 1
call near ptr _ZN4CPed11SetPedStateE9ePedState
loc_453f90:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
