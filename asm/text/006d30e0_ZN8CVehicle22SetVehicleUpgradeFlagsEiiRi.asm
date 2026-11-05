.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern MI_NITRO_BOTTLE_DOUBLE:byte
extern MI_NITRO_BOTTLE_LARGE:byte
extern MI_NITRO_BOTTLE_SMALL:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile14NitrousControlEa:near
extern _ZN12CAudioEngine19SetRadioBassSettingEa:near
public _ZN8CVehicle22SetVehicleUpgradeFlagsEiiRi
public loc_6d3105
public loc_6d311f
public loc_6d314e
public loc_6d3159
public loc_6d3179
public loc_6d3183
public loc_6d3189
public loc_6d31b3
public loc_6d31c3
public loc_6d31dc
public loc_6d3200
.text segment byte public use32 'CODE'
_ZN8CVehicle22SetVehicleUpgradeFlagsEiiRi:
mov eax, dword ptr [esp + 8]
cmp eax, 010h
push esi
mov esi, ecx
jne short loc_6d311f
mov ecx, dword ptr [esi + 038Ch]
mov eax, 020000h
db 085h,0C8h ; test eax, ecx
je short loc_6d3105
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx], edx
loc_6d3105:
or dword ptr [esi + 038Ch], eax
mov byte ptr [esi + 0B8h], 0
mov dword ptr [esi + 04Ch], 0
mov al, 1
pop esi
ret 0Ch
loc_6d311f:
cmp eax, 011h
jne short loc_6d3189
mov al, byte ptr [esi + 01D3h]
test al, al
jne short loc_6d3179
test byte ptr [esi + 042Eh], 010h
jne short loc_6d3179
mov al, byte ptr [esi + 01BEh]
cmp al, 1
je short loc_6d3183
test al, al
jne short loc_6d314e
mov byte ptr [esi + 01BEh], 1
jmp short loc_6d3159
loc_6d314e:
cmp al, 2
jne short loc_6d3159
mov byte ptr [esi + 01BEh], 0
loc_6d3159:
xor eax, eax
mov al, byte ptr [esi + 01BEh]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine19SetRadioBassSettingEa
or byte ptr [esi + 042Eh], 010h
mov al, 1
pop esi
ret 0Ch
loc_6d3179:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx], edx
loc_6d3183:
mov al, 1
pop esi
ret 0Ch
loc_6d3189:
cmp eax, 0Fh
jne short loc_6d3200
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne short loc_6d3200
movzx ecx, word ptr ds:[MI_NITRO_BOTTLE_LARGE]
mov eax, dword ptr [esp + 8]
cmp eax, ecx
mov byte ptr [esp + 0Ch], 2
jne short loc_6d31b3
mov byte ptr [esp + 0Ch], 5
jmp short loc_6d31c3
loc_6d31b3:
movzx edx, word ptr ds:[MI_NITRO_BOTTLE_DOUBLE]
cmp eax, edx
jne short loc_6d31c3
mov byte ptr [esp + 0Ch], 0Ah
loc_6d31c3:
test dword ptr [esi + 038Ch], 080000h
je short loc_6d31dc
movzx eax, word ptr ds:[MI_NITRO_BOTTLE_SMALL]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx], eax
loc_6d31dc:
mov edx, dword ptr [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN11CAutomobile14NitrousControlEa
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 05Ch]
mov eax, dword ptr [edx + 02B0h]
test eax, eax
jl short loc_6d3183
loc_6d3200:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
