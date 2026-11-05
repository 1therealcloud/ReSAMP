.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern fZero:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_85f070:byte
extern unk_969180:byte
extern unk_b793e4:byte
extern unk_b794c0:byte
extern unk_b79530:byte
public _ZN6CStats19UpdateSexAppealStatEv
public loc_55bf68
public loc_55bf84
public loc_55bff0
public loc_55c00d
public loc_55c030
public loc_55c038
public loc_55c040
public loc_55c048
public loc_55c04c
public loc_55c06d
public loc_55c082
public loc_55c093
public loc_55c0a4
public loc_55c0b4
.text segment byte public use32 'CODE'
_ZN6CStats19UpdateSexAppealStatEv:
sub esp, 014h
fld dword ptr ds:[unk_b794c0]
push 0
fmul dword ptr ds:[unk_858b8c]
push -1
mov dword ptr [esp + 8], 0
fstp dword ptr [esp + 0Ch]
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_55bf68
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push offset unk_b79530
mov ecx, eax
mov dword ptr ds:[unk_b79530], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_55bf68:
mov ecx, dword ptr ds:[unk_b79530]
test ecx, ecx
db 0Fh,084h,0D2h,00h,00h,00h ; je 0x55c048
mov eax, dword ptr [ecx + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_55bf84
lea esi, [ecx + 4]
loc_55bf84:
lea eax, [esp + 0Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi]
fsub dword ptr [eax]
add esp, 8
fld dword ptr [esi + 4]
pop esi
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_85f070]
fnstsw ax
test ah, 5
db 0Fh,08Ah,089h,00h,00h,00h ; jp 0x55c048
mov ecx, dword ptr ds:[unk_b79530]
fld dword ptr [ecx + 04C0h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[unk_858c4c]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr ds:[unk_858c4c]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_55bff0
fld dword ptr ds:[unk_858c4c]
jmp short loc_55c00d
loc_55bff0:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fld dword ptr ds:[fZero]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_55c00d
fstp st(0)
fld dword ptr ds:[fZero]
loc_55c00d:
movsx ecx, word ptr [ecx + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, byte ptr [edx + 04Dh]
dec eax
cmp eax, 0Ah
db 077h,01Eh ; ja 0x55c040
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x55c0b4]
dd offset loc_55c0b4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x55c0a4]
dd offset loc_55c0a4
loc_55c030:
fmul dword ptr ds:[unk_858c24]
jmp short loc_55c04c
loc_55c038:
fmul dword ptr ds:[unk_858b1c]
jmp short loc_55c04c
loc_55c040:
fmul dword ptr ds:[unk_858b8c]
jmp short loc_55c04c
loc_55c048:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_55c04c:
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 4]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_55c06d
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_55c082
loc_55c06d:
fcom dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_55c082
fstp st(0)
fld dword ptr ds:[unk_858c4c]
loc_55c082:
mov al, byte ptr ds:[unk_969180]
test al, al
je short loc_55c093
fstp st(0)
fld dword ptr ds:[unk_858c4c]
loc_55c093:
fstp dword ptr ds:[unk_b793e4]
add esp, 014h
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_55c0a4:
dd offset loc_55c038
dd offset loc_55c04c
dd offset loc_55c030
dd offset loc_55c040
loc_55c0b4:
db 00h,01h,01h,02h,00h,02h,00h,03h,01h,02h,00h,090h
.text ends
end
