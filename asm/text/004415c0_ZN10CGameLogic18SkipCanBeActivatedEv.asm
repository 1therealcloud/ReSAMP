.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CGameLogic11SkipVehicleE:byte
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern unk_b6f079:byte
public _ZN10CGameLogic18SkipCanBeActivatedEv
public loc_4415ed
public loc_441677
public loc_441696
public loc_4416b8
public loc_4416bb
.text segment byte public use32 'CODE'
_ZN10CGameLogic18SkipCanBeActivatedEv:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_4416bb
mov al, byte ptr ds:[unk_b6f079]
test al, al
jne near ptr loc_4416bb
mov eax, dword ptr ds:[_ZN10CGameLogic9SkipStateE]
cmp eax, 1
je short loc_4415ed
cmp eax, 4
jne near ptr loc_4416bb
loc_4415ed:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_441696
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 9
je near ptr loc_441677
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
test ecx, ecx
je short loc_441677
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 1
je short loc_441677
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 2
je short loc_441677
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 0Ah
jne short loc_441696
loc_441677:
mov eax, dword ptr ds:[_ZN10CGameLogic11SkipVehicleE]
test eax, eax
je short loc_4416b8
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr ds:[_ZN10CGameLogic11SkipVehicleE]
add esp, 8
cmp ecx, eax
je short loc_4416b8
loc_441696:
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 4
jne short loc_4416bb
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 047Ch]
add esp, 4
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
je short loc_4416bb
loc_4416b8:
mov al, 1
ret
loc_4416bb:
xor al, al
ret
db 090h,090h
.text ends
end
