.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile14NitrousControlEa:near
extern _ZN12CAudioEngine19SetRadioBassSettingEa:near
extern _ZN8CVehicle20m_aSpecialColVehicleE:byte
public _ZN8CVehicle24ClearVehicleUpgradeFlagsEii
public loc_6d325d
public loc_6d326d
public loc_6d3298
public loc_6d32a3
public loc_6d32bd
public loc_6d32c3
public loc_6d32f3
.text segment byte public use32 'CODE'
_ZN8CVehicle24ClearVehicleUpgradeFlagsEii:
mov eax, dword ptr [esp + 8]
cmp eax, 010h
push esi
mov esi, ecx
jne short loc_6d326d
test dword ptr [esi + 038Ch], 020000h
je short loc_6d325d
mov al, byte ptr [esi + 048Bh]
cmp al, 0FFh
jle short loc_6d325d
movsx eax, al
mov dword ptr [eax*4 + _ZN8CVehicle20m_aSpecialColVehicleE], 0
mov edx, dword ptr [esi]
mov byte ptr [esi + 048Bh], 0FFh
call dword ptr [edx + 0C0h]
mov byte ptr [esi + 0B8h], 0
mov dword ptr [esi + 04Ch], 03CA3D70Ah
loc_6d325d:
and dword ptr [esi + 038Ch], 0FFFDFFFFh
mov al, 1
pop esi
ret 8
loc_6d326d:
cmp eax, 011h
jne short loc_6d32c3
mov al, byte ptr [esi + 01D3h]
test al, al
jne short loc_6d32bd
test byte ptr [esi + 042Eh], 010h
je short loc_6d32bd
mov al, byte ptr [esi + 01BEh]
test al, al
jne short loc_6d3298
mov byte ptr [esi + 01BEh], 2
jmp short loc_6d32a3
loc_6d3298:
cmp al, 1
jne short loc_6d32a3
mov byte ptr [esi + 01BEh], 0
loc_6d32a3:
xor eax, eax
mov al, byte ptr [esi + 01BEh]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine19SetRadioBassSettingEa
and byte ptr [esi + 042Eh], 0EFh
loc_6d32bd:
mov al, 1
pop esi
ret 8
loc_6d32c3:
cmp eax, 0Fh
jne short loc_6d32f3
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne short loc_6d32f3
push -1
mov ecx, esi
call near ptr _ZN11CAutomobile14NitrousControlEa
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 05Ch]
mov ecx, dword ptr [eax + 02B0h]
test ecx, ecx
jl short loc_6d32bd
loc_6d32f3:
xor al, al
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
