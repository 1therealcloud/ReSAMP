.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _Z15FindPlayerSpeedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern sub_423000:near
extern sub_429300:near
extern sub_429520:near
extern sub_429600:near
extern unk_858b40:byte
public sub_429780
public loc_4297f0
public loc_429855
public loc_42987d
.text segment byte public use32 'CODE'
sub_429780:
sub esp, 018h
push esi
push -1
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [eax]
fmul dword ptr ds:[unk_858b40]
push -1
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 8]
lea eax, [esp + 018h]
fmul dword ptr ds:[unk_858b40]
push eax
fstp dword ptr [esp + 018h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
mov esi, dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
add esp, 0Ch
fadd dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 0Ch]
lea ecx, [eax + 030h]
jne near ptr loc_42987d
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_4297f0:
fsub dword ptr [ecx + 4]
sub esp, 8
fstp dword ptr [esp + 4]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esp + 014h]
fstp dword ptr [esi + 09B4h]
push esi
mov dword ptr [esi + 09A8h], ecx
call near ptr sub_423000
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 014h
test eax, eax
je short loc_429855
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 5
jne short loc_429855
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
push eax
push esi
call near ptr sub_429300
add esp, 010h
loc_429855:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
push eax
push esi
call near ptr sub_429520
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
push eax
push esi
call near ptr sub_429600
add esp, 020h
pop esi
add esp, 018h
ret
loc_42987d:
add eax, 030h
jmp near ptr loc_4297f0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
