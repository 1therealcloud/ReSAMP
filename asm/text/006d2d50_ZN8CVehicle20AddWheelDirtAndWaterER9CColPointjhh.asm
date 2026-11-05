.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__isSand:near
extern _CSurfaceData__isWDust:near
extern _CSurfaceData__isWGrass:near
extern _CSurfaceData__isWGravel:near
extern _CSurfaceData__isWMud:near
extern _CSurfaceData__isWSand:near
extern _CSurfaceData__isWSpray:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN4Fx_c11AddWheelMudEP8CVehicle7CVectorhf:near
extern _ZN4Fx_c12AddWheelDustEP8CVehicle7CVectorhf:near
extern _ZN4Fx_c12AddWheelSandEP8CVehicle7CVectorhf:near
extern _ZN4Fx_c13AddWheelGrassEP8CVehicle7CVectorhf:near
extern _ZN4Fx_c13AddWheelSprayEP8CVehicle7CVectorhhf:near
extern _ZN4Fx_c14AddWheelGravelEP8CVehicle7CVectorhf:near
extern _ZN8CWeather8WetRoadsE:byte
extern fZero:byte
extern g_fx:byte
extern g_surfaceInfos:byte
extern randomf:near
extern unk_858b8c:byte
extern unk_858ee8:byte
public _ZN8CVehicle20AddWheelDirtAndWaterER9CColPointjhh
public loc_6d2d77
public loc_6d2db4
public loc_6d2dfa
public loc_6d2e39
public loc_6d2e43
public loc_6d2e89
public loc_6d2ed3
public loc_6d2f06
public loc_6d2f50
public loc_6d2f83
public loc_6d2fec
.text segment byte public use32 'CODE'
_ZN8CVehicle20AddWheelDirtAndWaterER9CColPointjhh:
mov eax, dword ptr [esp + 8]
test eax, eax
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
jne short loc_6d2d77
movzx eax, byte ptr [esi + 023h]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isSand
test al, al
je near ptr loc_6d2fec
loc_6d2d77:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_6d2db4
mov ecx, dword ptr [edi + 012Ch]
mov edx, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esi]
push 1
push edx
mov edx, dword ptr [esi + 4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c13AddWheelSprayEP8CVehicle7CVectorhhf
xor eax, eax
pop edi
pop esi
ret 010h
loc_6d2db4:
movzx edx, byte ptr [esi + 023h]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isWGrass
test al, al
je short loc_6d2dfa
mov eax, dword ptr [edi + 012Ch]
mov ecx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esi]
push ecx
mov ecx, dword ptr [esi + 4]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esi + 8]
mov dword ptr [edx + 4], ecx
push edi
mov ecx, offset g_fx
mov dword ptr [edx + 8], eax
call near ptr _ZN4Fx_c13AddWheelGrassEP8CVehicle7CVectorhf
xor eax, eax
pop edi
pop esi
ret 010h
loc_6d2dfa:
movzx ecx, byte ptr [esi + 023h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isWGravel
test al, al
je short loc_6d2e43
mov edx, dword ptr [edi + 012Ch]
mov eax, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esi]
push eax
mov eax, dword ptr [esi + 4]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c14AddWheelGravelEP8CVehicle7CVectorhf
loc_6d2e39:
mov eax, 1
pop edi
pop esi
ret 010h
loc_6d2e43:
movzx eax, byte ptr [esi + 023h]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isWMud
test al, al
je short loc_6d2e89
mov ecx, dword ptr [edi + 012Ch]
mov edx, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esi]
push edx
mov edx, dword ptr [esi + 4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c11AddWheelMudEP8CVehicle7CVectorhf
xor eax, eax
pop edi
pop esi
ret 010h
loc_6d2e89:
movzx edx, byte ptr [esi + 023h]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isWDust
test al, al
je short loc_6d2f06
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6d2ed3
mov eax, dword ptr ds:[_ZN8CWeather8WetRoadsE]
push 03F8147AEh
push eax
call near ptr randomf
fcomp dword ptr ds:[unk_858b8c]
add esp, 8
fnstsw ax
test ah, 041h
je near ptr loc_6d2fec
loc_6d2ed3:
mov ecx, dword ptr [edi + 012Ch]
mov edx, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esi]
push edx
mov edx, dword ptr [esi + 4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12AddWheelDustEP8CVehicle7CVectorhf
xor eax, eax
pop edi
pop esi
ret 010h
loc_6d2f06:
movzx edx, byte ptr [esi + 023h]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isWSand
test al, al
je short loc_6d2f83
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6d2f50
mov eax, dword ptr ds:[_ZN8CWeather8WetRoadsE]
push 03F8147AEh
push eax
call near ptr randomf
fcomp dword ptr ds:[unk_858b8c]
add esp, 8
fnstsw ax
test ah, 041h
je near ptr loc_6d2fec
loc_6d2f50:
mov ecx, dword ptr [edi + 012Ch]
mov edx, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esi]
push edx
mov edx, dword ptr [esi + 4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12AddWheelSandEP8CVehicle7CVectorhf
xor eax, eax
pop edi
pop esi
ret 010h
loc_6d2f83:
movzx edx, byte ptr [esi + 023h]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isWSpray
test al, al
je near ptr loc_6d2e39
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne near ptr loc_6d2e39
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne near ptr loc_6d2e39
mov eax, dword ptr [edi + 012Ch]
mov ecx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esi]
push 0
push ecx
mov ecx, dword ptr [esi + 4]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esi + 8]
mov dword ptr [edx + 4], ecx
push edi
mov ecx, offset g_fx
mov dword ptr [edx + 8], eax
call near ptr _ZN4Fx_c13AddWheelSprayEP8CVehicle7CVectorhhf
loc_6d2fec:
pop edi
xor eax, eax
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
