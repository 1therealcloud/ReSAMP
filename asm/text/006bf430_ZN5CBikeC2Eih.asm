.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN13CRideAnimDataC2Ev:near
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
extern _ZN16cHandlingDataMgr16GetFlyingPointerEh:near
extern _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i:near
extern _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity:near
extern _ZN5CBike20SetupSuspensionLinesEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CMatrixaSERKS_:near
extern _ZN8CVehicle13SetModelIndexEj:near
extern _ZN8CVehicleC2Eh:near
extern _ZTV5CBike:byte
extern _eh_handler_6bf430:near
extern mod_HandlingManager:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_8595ec:byte
extern unk_871280:byte
extern unk_871288:byte
extern unk_b5d4bc:byte
extern unk_c2b9dc:byte
extern unk_c3491c:byte
public _ZN5CBikeC2Eih
public loc_6bf4c1
public loc_6bf4c7
public loc_6bf61f
public loc_6bf628
public loc_6bf690
public loc_6bf6e0
public loc_6bf760
.text segment byte public use32 'CODE'
_ZN5CBikeC2Eih:
push -1
push offset _eh_handler_6bf430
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
xor ebx, ebx
mov dword ptr [esi], offset _ZTV5CBike
mov dword ptr [esp + 028h], ebx
mov dword ptr [esi + 060Ch], ebx
mov dword ptr [esi + 0610h], ebx
lea edi, [esi + 0640h]
mov ecx, edi
mov byte ptr [esp + 028h], 1
call near ptr _ZN13CRideAnimDataC2Ev
mov ecx, dword ptr [esp + 030h]
mov ebp, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ebp + 04Ah]
cmp dword ptr [ebp + 03Ch], 9
mov byte ptr [esp + 028h], 2
mov dword ptr [esp + 034h], edx
jne short loc_6bf4c7
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 038h]
shl eax, 5
mov eax, dword ptr [eax + unk_b5d4bc]
cmp eax, 2
mov dword ptr [edi], eax
jl short loc_6bf4c1
cmp eax, 6
jle short loc_6bf4c7
loc_6bf4c1:
mov dword ptr [edi], 2
loc_6bf4c7:
mov ecx, dword ptr [esp + 030h]
mov eax, 9
push ecx
mov ecx, esi
mov dword ptr [esi + 0594h], eax
mov dword ptr [esi + 0590h], eax
mov dword ptr [esi + 07BCh], ebx
mov word ptr [esi + 07A8h], bx
mov byte ptr [esi + 0614h], bl
call near ptr _ZN8CVehicle13SetModelIndexEj
lea edx, [esi + 05A0h]
mov edi, edx
xor eax, eax
mov ecx, 0Ah
push edx
rep stosd
mov edx, dword ptr [esi + 018h]
push edx
call near ptr _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
mov edx, dword ptr [esp + 03Ch]
movzx eax, dl
mov ecx, eax
imul ecx, ecx, 0E0h
shl eax, 6
lea ecx, [ecx + unk_c2b9dc]
add eax, offset unk_c3491c
mov dword ptr [esi + 0384h], ecx
add esp, 8
mov dword ptr [esi + 063Ch], eax
mov eax, dword ptr [ecx + 0D0h]
push edx
mov ecx, offset mod_HandlingManager
mov dword ptr [esi + 038Ch], eax
call near ptr _ZN16cHandlingDataMgr16GetFlyingPointerEh
mov ecx, dword ptr ds:[unk_871288]
push 1
lea edx, [esi + 0437h]
push edx
mov dword ptr [esi + 0388h], eax
mov dword ptr [esi + 0740h], ecx
lea eax, [esi + 0436h]
push eax
lea ecx, [esi + 0435h]
push ecx
lea edx, [esi + 0434h]
push edx
mov ecx, ebp
call near ptr _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i
mov dword ptr [esi + 0798h], ebx
mov dword ptr [esi + 079Ch], ebx
mov dword ptr [esi + 07A0h], ebx
fld dword ptr [ebp + 058h]
fmul dword ptr ds:[unk_8595ec]
mov ecx, dword ptr [esi + 0384h]
mov byte ptr [esi + 07B4h], bl
fptan
mov byte ptr [esi + 07B5h], bl
fstp st(0)
fstp dword ptr [esi + 07A4h]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 08Ch], eax
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [esi + 090h], edx
lea eax, [ecx + 014h]
mov edi, dword ptr [eax]
lea edx, [esi + 0A4h]
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov dword ptr [esi + 0ACh], 03DCCCCCDh
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6bf61f
fld dword ptr [ecx + 010h]
fdiv dword ptr ds:[unk_871280]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 098h]
jmp short loc_6bf628
loc_6bf61f:
mov edx, dword ptr [ecx + 010h]
mov dword ptr [esi + 098h], edx
loc_6bf628:
mov dword ptr [esi + 09Ch], 03D4CCCCDh
mov eax, dword ptr [ecx + 024h]
mov dword ptr [esi + 0A0h], eax
mov dword ptr [esi + 0494h], ebx
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 04A0h], ebx
mov dword ptr [esi + 0800h], ebx
mov dword ptr [esi + 04CCh], ebx
mov dword ptr [esi + 0808h], ebx
mov dword ptr [esi + 07ACh], 03F800000h
mov dword ptr [esi + 07B0h], ebx
mov dword ptr [esi + 07B8h], ebx
lea ecx, [esi + 074Eh]
lea eax, [esi + 0758h]
mov edx, 2
jmp short loc_6bf690
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_6bf690:
mov dword ptr [eax - 8], ebx
mov dword ptr [eax], ebx
mov dword ptr [eax + 0B4h], ebx
mov dword ptr [eax - 014h], ebx
add eax, 4
mov byte ptr [ecx - 2], bl
mov byte ptr [ecx], bl
mov byte ptr [ecx - 0F2h], bl
inc ecx
dec edx
jne short loc_6bf690
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
lea eax, [esi + 0710h]
lea ecx, [esi + 07D0h]
mov dword ptr [esp + 030h], 4
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6bf6e0:
mov edi, dword ptr [esp + 014h]
mov edx, ecx
mov dword ptr [edx], edi
mov edi, dword ptr [esp + 018h]
mov dword ptr [edx + 4], edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], edi
mov edi, dword ptr [esp + 030h]
mov edx, 03F800000h
mov dword ptr [eax + 0B0h], ebx
mov dword ptr [eax], edx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 020h], ebx
add eax, 4
add ecx, 0Ch
dec edi
mov dword ptr [esp + 030h], edi
jne short loc_6bf6e0
mov byte ptr [esi + 0804h], bl
mov byte ptr [esi + 0805h], bl
mov byte ptr [esi + 0806h], bl
mov dword ptr [esi + 0790h], ebx
mov dword ptr [esi + 0794h], edx
mov eax, dword ptr [ebp + 014h]
mov edi, dword ptr [eax + 02Ch]
cmp dword ptr [edi + 010h], ebx
mov ebp, 047C34FFFh
jne short loc_6bf760
push ebx
push 080h
mov byte ptr [edi + 6], 4
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr [edi + 010h], eax
add esp, 8
mov dword ptr [eax + 028h], ebp
loc_6bf760:
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ecx + 8], ebp
mov ecx, esi
call near ptr _ZN5CBike20SetupSuspensionLinesEv
mov al, byte ptr [esi + 03DBh]
mov ecx, dword ptr [esi + 014h]
and al, 0FBh
mov byte ptr [esi + 03BAh], bl
mov byte ptr [esi + 03BBh], bl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr [esi + 03DBh], al
mov al, byte ptr [esi + 036h]
and al, 7
or al, 010h
mov byte ptr [esi + 036h], al
mov al, byte ptr [esi + 0429h]
and al, 0F0h
push ecx
lea ecx, [esi + 05CCh]
mov dword ptr [esi + 03ACh], edx
mov byte ptr [esi + 0484h], bl
mov byte ptr [esi + 0429h], al
mov byte ptr [esi + 05C8h], bl
call near ptr _ZN7CMatrixaSERKS_
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
lea edx, [esi + 0630h]
mov dword ptr [edx], eax
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ecx
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
push esi
lea ecx, [esi + 0138h]
mov dword ptr [edx + 8], eax
call near ptr _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity
mov ecx, dword ptr [esp + 020h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
