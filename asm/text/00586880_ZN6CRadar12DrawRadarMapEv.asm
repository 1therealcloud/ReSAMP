.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17FindPlayerVehicleib:near
extern _Z29FindPlayerCentreOfWorldForMapi:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar13DrawRadarMaskEv:near
extern _ZN6CRadar14SetupRadarRectEii:near
extern _ZN6CRadar15DrawAreaOnRadarERK5CRectRK5CRGBAb:near
extern _ZN6CRadar16DrawRadarSectionEiii:near
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern _ZN6CRadar19StreamRadarSectionsEii:near
extern _ZN6CRadar20DrawRadarGangOverlayEb:near
extern __ftol2:near
extern _ceil:near
extern _floor:near
extern _radToDeg:byte
extern fRadarRotationCos:byte
extern fRadarRotationSin:byte
extern unk_858c4c:byte
extern unk_858f44:byte
extern unk_858fbc:byte
extern unk_859a94:byte
extern unk_8631f0:byte
extern unk_866b80:byte
extern unk_baa24c:byte
public _ZN6CRadar12DrawRadarMapEv
public loc_586adf
.text segment byte public use32 'CODE'
_ZN6CRadar12DrawRadarMapEv:
sub esp, 02Ch
push ebx
push ebp
push esi
push edi
call near ptr _ZN6CRadar13DrawRadarMaskEv
fld dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fadd dword ptr ds:[unk_859a94]
sub esp, 8
fld dword ptr ds:[unk_baa24c]
fadd dword ptr ds:[unk_859a94]
fstp dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858f44]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858f44]
mov esi, eax
fsubr dword ptr ds:[unk_858fbc]
fstp qword ptr [esp]
call near ptr _ceil
call near ptr __ftol2
mov edi, eax
push edi
push esi
call near ptr _ZN6CRadar14SetupRadarRectEii
push edi
push esi
call near ptr _ZN6CRadar19StreamRadarSectionsEii
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 5
call dword ptr [eax + 020h]
lea ebx, [edi - 1]
lea ebp, [esi - 1]
push ebx
push ebp
call near ptr _ZN6CRadar16DrawRadarSectionEiii
push ebx
push esi
call near ptr _ZN6CRadar16DrawRadarSectionEiii
lea eax, [esi + 1]
push ebx
push eax
call near ptr _ZN6CRadar16DrawRadarSectionEiii
add esp, 040h
push edi
push ebp
call near ptr _ZN6CRadar16DrawRadarSectionEiii
push edi
push esi
call near ptr _ZN6CRadar16DrawRadarSectionEiii
push edi
lea ebx, [esi + 1]
push ebx
call near ptr _ZN6CRadar16DrawRadarSectionEiii
inc edi
push edi
push ebp
call near ptr _ZN6CRadar16DrawRadarSectionEiii
push edi
push esi
call near ptr _ZN6CRadar16DrawRadarSectionEiii
push edi
push ebx
call near ptr _ZN6CRadar16DrawRadarSectionEiii
push 0
call near ptr _ZN6CRadar20DrawRadarGangOverlayEb
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 03Ch
test eax, eax
je near ptr loc_586adf
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
jne near ptr loc_586adf
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], 021Bh
je near ptr loc_586adf
lea ecx, [esp + 020h]
push 0
push ecx
call near ptr _Z29FindPlayerCentreOfWorldForMapi
fld qword ptr ds:[unk_866b80]
fsin
mov edx, dword ptr ds:[fRadarRotationSin]
mov eax, dword ptr ds:[fRadarRotationCos]
push 0
push -1
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
fstp dword ptr ds:[fRadarRotationSin]
fld qword ptr ds:[unk_866b80]
fcos
fstp dword ptr ds:[fRadarRotationCos]
call near ptr _Z17FindPlayerVehicleib
mov esi, dword ptr [eax + 014h]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [esp + 038h]
fsub dword ptr ds:[unk_858c4c]
mov ecx, dword ptr [eax + 014h]
add esp, 018h
push 0
fstp dword ptr [esp + 030h]
push 0C8h
fld dword ptr [ecx + 018h]
push 014h
fchs
push 0AFh
fld dword ptr [esi + 028h]
fpatan
push 014h
lea ecx, [esp + 02Ch]
fmul dword ptr ds:[_radToDeg]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [esp + 038h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 034h]
fadd dword ptr ds:[unk_858c4c]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 038h]
fadd dword ptr ds:[unk_8631f0]
fstp dword ptr [esp + 044h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 034h]
push edx
call near ptr _ZN6CRadar15DrawAreaOnRadarERK5CRectRK5CRGBAb
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
mov dword ptr ds:[fRadarRotationSin], eax
mov dword ptr ds:[fRadarRotationCos], ecx
loc_586adf:
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [edx + 020h]
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
