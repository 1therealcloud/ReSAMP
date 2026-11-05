.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed19SetPedPositionInCarEv:near
extern sub_6513a0:near
extern unk_858c20:byte
public CTaskSimpleCarShuffle__m20
public loc_646947
public loc_646954
.text segment byte public use32 'CODE'
CTaskSimpleCarShuffle__m20:
mov edx, dword ptr [ecx + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_646954
test edx, edx
je short loc_646947
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
je short loc_646954
loc_646947:
mov ecx, esi
call near ptr _ZN4CPed19SetPedPositionInCarEv
mov al, 1
pop esi
ret 4
loc_646954:
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx + 018h]
push edx
push eax
push esi
call near ptr sub_6513a0
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
