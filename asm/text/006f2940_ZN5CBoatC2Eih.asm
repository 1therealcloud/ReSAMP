.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
extern _ZN16cHandlingDataMgr14GetBoatPointerEh:near
extern _ZN16cHandlingDataMgr16GetFlyingPointerEh:near
extern _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i:near
extern _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle13SetModelIndexEj:near
extern _ZN8CVehicleC2Eh:near
extern _ZTV5CBoat:byte
extern _eh_handler_6f2940:near
extern mod_HandlingManager:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_872184:byte
extern unk_c2b9dc:byte
public _ZN5CBoatC2Eih
public loc_6f2afe
public loc_6f2b07
public loc_6f2bb3
public loc_6f2bd0
.text segment byte public use32 'CODE'
_ZN5CBoatC2Eih:
push -1
push offset _eh_handler_6f2940
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
mov eax, dword ptr [esp + 024h]
push ebx
push ebp
push esi
push edi
mov esi, ecx
push eax
mov dword ptr [esp + 014h], esi
call near ptr _ZN8CVehicleC2Eh
xor edx, edx
mov dword ptr [esi], offset _ZTV5CBoat
xor eax, eax
lea edi, [esi + 05E0h]
mov ecx, 6
rep stosd
mov eax, dword ptr [esp + 030h]
mov ebp, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ebx, word ptr [ebp + 04Ah]
mov ecx, 5
mov dword ptr [esi + 0594h], ecx
mov dword ptr [esi + 0590h], ecx
lea ecx, [esi + 0610h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], edx
lea ecx, [esi + 061Ch]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], edx
mov byte ptr [esi + 063Dh], dl
mov dword ptr [esi + 05A0h], edx
mov dword ptr [esi + 05A4h], edx
mov dword ptr [esi + 05A8h], edx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0600h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], edx
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], edx
call near ptr _ZN8CVehicle13SetModelIndexEj
lea edx, [esi + 05B0h]
mov edi, edx
xor eax, eax
mov ecx, 0Ch
push edx
rep stosd
mov edx, dword ptr [esi + 018h]
push edx
call near ptr _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
movzx eax, bl
imul eax, eax, 0E0h
lea eax, [eax + unk_c2b9dc]
add esp, 8
mov dword ptr [esi + 0384h], eax
mov eax, dword ptr [eax + 0D0h]
push ebx
mov ecx, offset mod_HandlingManager
mov dword ptr [esi + 038Ch], eax
call near ptr _ZN16cHandlingDataMgr16GetFlyingPointerEh
push ebx
mov ecx, offset mod_HandlingManager
mov dword ptr [esi + 0388h], eax
call near ptr _ZN16cHandlingDataMgr14GetBoatPointerEh
push 1
lea ecx, [esi + 0437h]
push ecx
lea edx, [esi + 0436h]
mov dword ptr [esi + 05F8h], eax
push edx
lea eax, [esi + 0435h]
push eax
lea ecx, [esi + 0434h]
push ecx
mov ecx, ebp
call near ptr _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i
mov ecx, dword ptr [esi + 0384h]
mov edx, dword ptr [ecx + 4]
mov dword ptr [esi + 08Ch], edx
fld dword ptr [ecx + 0Ch]
fmul dword ptr ds:[unk_858b8c]
lea eax, [ecx + 014h]
lea edx, [esi + 0A4h]
fstp dword ptr [esi + 090h]
mov edi, dword ptr [eax]
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov dword ptr [esi + 09Ch], 03DCCCCCDh
mov edx, dword ptr [ecx + 024h]
mov dword ptr [esi + 0A0h], edx
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6f2afe
fld dword ptr [ecx + 010h]
fdiv dword ptr ds:[unk_872184]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 098h]
jmp short loc_6f2b07
loc_6f2afe:
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esi + 098h], eax
loc_6f2b07:
mov ecx, dword ptr [esi + 040h]
mov dl, byte ptr [esi + 05ACh]
xor ebx, ebx
or ecx, 08000100h
mov dword ptr [esi + 040h], ecx
or dl, 7
xor eax, eax
mov dword ptr [esi + 0494h], ebx
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 04A0h], ebx
mov dword ptr [esi + 058Ch], ebx
mov byte ptr [esi + 063Ch], bl
mov dword ptr [esi + 0640h], 040E00000h
mov dword ptr [esi + 0604h], ebx
mov byte ptr [esi + 05ACh], dl
mov dword ptr [esi + 05FCh], 0C61C3FF6h
mov dword ptr [esi + 0608h], ebx
mov dword ptr [esi + 060Ch], ebx
mov word ptr [esi + 0644h], bx
lea edi, [esi + 0748h]
mov ecx, 020h
rep stosd
cmp word ptr [esi + 022h], 01E4h
mov byte ptr [esi + 04ABh], 014h
mov byte ptr [esi + 05EAh], 2
jne short loc_6f2bb3
mov dword ptr [esi + 05E0h], 03EA0D97Ch
mov dword ptr [esi + 05E4h], 0BEA0D97Ch
mov word ptr [esi + 05E8h], 4
jmp short loc_6f2bd0
loc_6f2bb3:
mov dword ptr [esi + 05E0h], 03F20D97Ch
mov dword ptr [esi + 05E4h], 0BF20D97Ch
mov word ptr [esi + 05E8h], 3
loc_6f2bd0:
push esi
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity
mov ecx, dword ptr [esp + 020h]
pop edi
mov dword ptr [esi + 062Ch], ebx
mov dword ptr [esi + 0628h], ebx
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
db 090h
.text ends
end
