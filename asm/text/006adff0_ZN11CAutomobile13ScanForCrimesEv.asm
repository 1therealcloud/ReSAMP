.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_85a700:byte
public _ZN11CAutomobile13ScanForCrimesEv
public loc_6ae05d
public loc_6ae060
public loc_6ae078
public loc_6ae07b
public loc_6ae0c8
.text segment byte public use32 'CODE'
_ZN11CAutomobile13ScanForCrimesEv:
push esi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_6ae0c8
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
test ecx, ecx
jne near ptr loc_6ae0c8
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov cx, word ptr [eax + 045Ch]
add esp, 8
test cx, cx
je near ptr loc_6ae0c8
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je near ptr loc_6ae0c8
mov al, byte ptr [eax + 036h]
and al, 0F8h
cmp al, 028h
je short loc_6ae0c8
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6ae05d
lea esi, [eax + 030h]
jmp short loc_6ae060
loc_6ae05d:
add esi, 4
loc_6ae060:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_6ae078
lea eax, [ecx + 030h]
jmp short loc_6ae07b
loc_6ae078:
add eax, 4
loc_6ae07b:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a700]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_6ae0c8
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + _ZN6CWorld7PlayersE]
push 1
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
loc_6ae0c8:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
