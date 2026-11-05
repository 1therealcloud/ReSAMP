.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZNK4CPed7IsAliveEv:near
extern unk_866bec:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f858:byte
public sub_618800
public loc_61885f
public loc_61886b
public loc_61886e
public loc_618895
public loc_61889e
.text segment byte public use32 'CODE'
sub_618800:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_618895
mov eax, dword ptr [eax + 4]
add eax, 010h
test eax, eax
je short loc_618895
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_618895
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je short loc_618895
cmp word ptr ds:[unk_b6f858], 7
je short loc_61889e
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_866bec]
fnstsw ax
test ah, 5
jp short loc_61889e
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_61885f
mov ecx, offset unk_b6f02c
loc_61885f:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_61886b
add eax, 030h
jmp short loc_61886e
loc_61886b:
lea eax, [esi + 4]
loc_61886e:
push ecx
push eax
lea eax, [esp + 0Ch]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fcompp
fnstsw ax
test ah, 5
jp short loc_61889e
loc_618895:
xor al, al
pop esi
add esp, 0Ch
ret 8
loc_61889e:
mov al, 1
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
