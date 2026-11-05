.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPickup__GetPickupCoords:near
extern _Z13FindPlayerPedi:near
extern _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs:near
extern _ZN10C3dMarkers15PlaceMarkerConeEjR7CVectorfhhhhtfsh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CRadar19GetRadarTraceColourEjh:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN8CPickups20GetActualPickupIndexEi:near
extern _ZN8CPickups8aPickUpsE:byte
extern unk_858ca0:byte
extern unk_858cc8:byte
extern unk_858f08:byte
extern unk_858fa8:byte
extern unk_859aa8:byte
extern unk_859bb4:byte
extern unk_ba8716:byte
extern unk_baa26e:byte
public _ZN6CRadar13Draw3dMarkersEv
public loc_585c02
public loc_585c4e
public loc_585c6b
public loc_585ca0
public loc_585cb5
public loc_585cee
public loc_585d12
public loc_585d14
public loc_585d25
public loc_585d3b
public loc_585d3e
public loc_585d62
public loc_585d68
public loc_585db4
public loc_585deb
public loc_585ded
public loc_585dfe
public loc_585e0a
public loc_585e0d
public loc_585e6f
public loc_585e7f
public loc_585ec1
public loc_585ec3
public loc_585ee4
public loc_585ee9
public loc_585f13
public loc_585f27
public loc_585f51
public loc_585f5f
public loc_585f98
public loc_585f9a
public loc_585f9f
public loc_585fa2
public loc_585fc4
.text segment byte public use32 'CODE'
_ZN6CRadar13Draw3dMarkersEv:
sub esp, 038h
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov dword ptr [esp + 010h], ebx
mov edi, offset unk_ba8716
loc_585c02:
xor eax, eax
mov al, byte ptr [edi - 1]
test al, 2
db 0Fh,084h,093h,03h,00h,00h ; je 0x585fa2
mov edx, dword ptr [edi - 026h]
xor ecx, ecx
mov cl, al
shr cl, 3
and eax, 0FFFFFF01h
and ecx, 0FFFFFF01h
push ecx
push eax
push edx
call near ptr _ZN6CRadar19GetRadarTraceColourEjh
mov cl, byte ptr [edi]
mov esi, eax
xor eax, eax
mov al, cl
add esp, 0Ch
shr eax, 2
and eax, 0Fh
dec eax
cmp eax, 6
db 0Fh,087h,05Bh,03h,00h,00h ; ja 0x585fa2
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x585fc4]
dd offset loc_585fc4
loc_585c4e:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne near ptr loc_585fa2
mov al, byte ptr [edi]
and al, 3
cmp al, 3
je short loc_585c6b
cmp al, 1
jne near ptr loc_585fa2
loc_585c6b:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_585fa2
mov eax, dword ptr [edi - 6]
test eax, eax
je short loc_585ca0
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
jne short loc_585cb5
mov eax, dword ptr [edi - 6]
test eax, eax
jne near ptr loc_585fa2
loc_585ca0:
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
jne near ptr loc_585fa2
loc_585cb5:
movzx edx, word ptr [edi - 012h]
push 0
push 03E4CCCCDh
push 0800h
push 0E4h
push 0
push 0
push 0FFh
push 040000000h
lea ecx, [edi - 01Eh]
push ecx
shl edx, 010h
or edx, ebx
push 1
push edx
call near ptr _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs
jmp near ptr loc_585f9f
loc_585cee:
mov edx, dword ptr [edi - 022h]
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ebp, dword ptr [ebx + 4]
mov eax, edx
sar eax, 8
cmp byte ptr [eax + ebp*1], dl
jne short loc_585d12
mov edx, dword ptr [ebx]
imul eax, eax, 0A18h
add eax, edx
mov ebx, eax
jmp short loc_585d14
loc_585d12:
xor ebx, ebx
loc_585d14:
and cl, 3
cmp cl, 3
je short loc_585d25
cmp cl, 1
jne near ptr loc_585fa2
loc_585d25:
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 014h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_585d3b
add eax, 030h
jmp short loc_585d3e
loc_585d3b:
lea eax, [ebx + 4]
loc_585d3e:
cmp word ptr [ebx + 022h], 0229h
mov ecx, dword ptr [eax]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], eax
jne short loc_585d62
fmul dword ptr ds:[unk_858cc8]
jmp short loc_585d68
loc_585d62:
fmul dword ptr ds:[unk_858f08]
loc_585d68:
fadd dword ptr [esp + 02Ch]
push 1
push 5
push 03E4CCCCDh
fadd dword ptr ds:[unk_858ca0]
push 0400h
mov ecx, esi
push 0FFh
shr ecx, 8
fstp dword ptr [esp + 040h]
push ecx
movzx ecx, word ptr [edi - 012h]
mov edx, esi
shr edx, 010h
shr esi, 018h
push edx
push esi
mov esi, dword ptr [esp + 030h]
shl ecx, 010h
push 040000000h
lea eax, [esp + 048h]
or ecx, esi
jmp near ptr loc_585f98
loc_585db4:
mov edx, dword ptr [edi - 022h]
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ebp, dword ptr [ebx + 4]
mov eax, edx
sar eax, 8
cmp byte ptr [eax + ebp*1], dl
jne short loc_585deb
mov ebp, dword ptr [ebx]
imul eax, eax, 07C4h
add eax, ebp
test eax, eax
je short loc_585deb
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_585ded
mov eax, dword ptr [eax + 058Ch]
jmp short loc_585ded
loc_585deb:
xor eax, eax
loc_585ded:
and cl, 3
cmp cl, 3
je short loc_585dfe
cmp cl, 1
jne near ptr loc_585fa2
loc_585dfe:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_585e0a
lea eax, [ecx + 030h]
jmp short loc_585e0d
loc_585e0a:
add eax, 4
loc_585e0d:
mov edx, dword ptr [eax]
push 1
push 5
push 03E4CCCCDh
mov dword ptr [esp + 03Ch], edx
mov ecx, dword ptr [eax + 4]
push 0400h
mov dword ptr [esp + 044h], ecx
mov edx, dword ptr [eax + 8]
push 0FFh
mov eax, esi
shr eax, 8
push eax
movzx eax, word ptr [edi - 012h]
mov ecx, esi
shr ecx, 010h
push ecx
shr esi, 018h
mov dword ptr [esp + 054h], edx
push esi
fld dword ptr [esp + 058h]
push 03F99999Ah
fadd dword ptr ds:[unk_859aa8]
lea edx, [esp + 054h]
push edx
mov edx, dword ptr [esp + 038h]
shl eax, 010h
fstp dword ptr [esp + 060h]
or eax, edx
push eax
jmp near ptr loc_585f9a
loc_585e6f:
mov al, cl
and al, 3
cmp al, 3
je short loc_585e7f
cmp al, 1
jne near ptr loc_585fa2
loc_585e7f:
and cl, 03Ch
cmp cl, 0Ch
mov ecx, dword ptr [edi - 022h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
jne short loc_585ee9
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov ebp, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + ebp*1], cl
jne short loc_585ec1
mov ecx, dword ptr [edx]
imul eax, eax, 019Ch
add eax, ecx
jmp short loc_585ec3
loc_585ec1:
xor eax, eax
loc_585ec3:
movsx ecx, word ptr [eax + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [edx + 014h]
mov edx, dword ptr [ecx + 014h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov dword ptr [esp + 014h], edx
je short loc_585ee4
lea eax, [ecx + 030h]
jmp short loc_585f13
loc_585ee4:
add eax, 4
jmp short loc_585f13
loc_585ee9:
push ecx
mov dword ptr [esp + 018h], 040000000h
call near ptr _ZN8CPickups20GetActualPickupIndexEi
add esp, 4
test eax, eax
jl short loc_585f27
mov ecx, eax
lea edx, [esp + 03Ch]
shl ecx, 5
push edx
add ecx, offset _ZN8CPickups8aPickUpsE
call near ptr CPickup__GetPickupCoords
loc_585f13:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], eax
loc_585f27:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_585f51
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
jne short loc_585f51
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 014h]
fadd dword ptr ds:[unk_859bb4]
jmp short loc_585f5f
loc_585f51:
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 014h]
fadd dword ptr ds:[unk_858fa8]
loc_585f5f:
push 1
fstp dword ptr [esp + 024h]
push 5
push 03E4CCCCDh
push 0400h
push 0FFh
mov ecx, esi
shr ecx, 8
push ecx
movzx ecx, word ptr [edi - 012h]
mov edx, esi
shr edx, 010h
push edx
shr esi, 018h
push esi
shl ecx, 010h
push 03F4CCCCDh
lea eax, [esp + 03Ch]
or ecx, ebx
loc_585f98:
push eax
push ecx
loc_585f9a:
call near ptr _ZN10C3dMarkers15PlaceMarkerConeEjR7CVectorfhhhhtfsh
loc_585f9f:
add esp, 02Ch
loc_585fa2:
mov ebx, dword ptr [esp + 010h]
inc ebx
add edi, 028h
cmp edi, offset unk_baa26e
mov dword ptr [esp + 010h], ebx
db 0Fh,08Ch,048h,0FCh,0FFh,0FFh ; jl 0x585c02
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
mov edi, edi
loc_585fc4:
dd offset loc_585cee
dd offset loc_585db4
dd offset loc_585e6f
dd offset loc_585fa2
dd offset loc_585c4e
dd offset loc_585fa2
dd offset loc_585e6f
.text ends
end
