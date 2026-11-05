.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
extern _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i:near
extern _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle13SetModelIndexEj:near
extern _ZN8CVehicleC2Eh:near
extern _ZTV6CTrain:byte
extern _eh_handler_6f6030:near
extern _rand:near
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_872364:byte
extern unk_c2b9dc:byte
public _ZN6CTrainC2Eih
public loc_6f6119
public loc_6f6139
public loc_6f628b
public loc_6f6294
.text segment byte public use32 'CODE'
_ZN6CTrainC2Eih:
push -1
push offset _eh_handler_6f6030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 018h]
push ebx
push ebp
push esi
push edi
mov esi, ecx
push eax
mov dword ptr [esp + 014h], esi
call near ptr _ZN8CVehicleC2Eh
xor eax, eax
mov dword ptr [esi], offset _ZTV6CTrain
lea edi, [esi + 05D8h]
mov ecx, 024h
rep stosd
mov ecx, dword ptr [esp + 024h]
mov ebp, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, 6
mov dword ptr [esi + 0594h], eax
mov dword ptr [esi + 0590h], eax
movzx eax, byte ptr [ebp + 04Ah]
imul eax, eax, 0E0h
lea eax, [eax + unk_c2b9dc]
mov dword ptr [esi + 0384h], eax
mov edx, dword ptr [eax + 0D0h]
push ecx
xor ebx, ebx
mov ecx, esi
mov dword ptr [esp + 020h], ebx
mov dword ptr [esi + 038Ch], edx
call near ptr _ZN8CVehicle13SetModelIndexEj
lea edx, [esi + 0668h]
xor eax, eax
mov edi, edx
mov ecx, 011h
rep stosd
mov eax, dword ptr [esi + 018h]
push edx
push eax
call near ptr _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
add esp, 8
cmp word ptr [esi + 022h], 023Ah
mov edi, 014h
mov al, 2
mov word ptr [esi + 0610h], di
mov byte ptr [esi + 0612h], al
jne short loc_6f6119
mov edx, 03FA00000h
mov ecx, 03E800000h
mov dword ptr [esi + 0608h], edx
mov dword ptr [esi + 060Ch], ecx
mov dword ptr [esi + 0620h], edx
mov dword ptr [esi + 0624h], ecx
jmp short loc_6f6139
loc_6f6119:
mov dword ptr [esi + 0608h], 0BFA0D97Ch
mov dword ptr [esi + 060Ch], ebx
mov dword ptr [esi + 0620h], 03FA0D97Ch
mov dword ptr [esi + 0624h], ebx
loc_6f6139:
mov byte ptr [esi + 062Ah], al
mov word ptr [esi + 0628h], di
mov cl, byte ptr [esi + 05B8h]
mov dl, byte ptr [esi + 05B9h]
and cl, 0D9h
and dl, 0FAh
or cl, 081h
or dl, al
mov byte ptr [esi + 05B8h], cl
mov byte ptr [esi + 05B9h], dl
mov byte ptr [esi + 05CAh], bl
call near ptr _rand
mov cl, byte ptr [esi + 05CBh]
and al, 3
and cl, 0F0h
or al, cl
mov byte ptr [esi + 05CBh], al
call near ptr _rand
mov dl, byte ptr [esi + 05CBh]
mov ecx, dword ptr [esi + 040h]
and al, 3
inc al
shl al, 4
and dl, 0Fh
and al, 0F0h
or al, dl
mov edx, dword ptr [esi + 01Ch]
or ecx, 020000h
mov byte ptr [esi + 05CBh], al
mov dword ptr [esi + 05CCh], ebx
mov byte ptr [esi + 0488h], 5
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 040h], ecx
push 1
or edx, 1
lea ecx, [esi + 0437h]
push ecx
mov dword ptr [esi + 01Ch], edx
lea edx, [esi + 0436h]
mov dword ptr [esi + 05C4h], eax
push edx
lea eax, [esi + 0435h]
push eax
lea ecx, [esi + 0434h]
push ecx
mov ecx, ebp
mov word ptr [esi + 05C8h], bx
mov byte ptr [esi + 05C0h], bl
mov dword ptr [esi + 05A8h], ebx
mov dword ptr [esi + 05A4h], ebx
mov dword ptr [esi + 05BCh], ebx
call near ptr _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i
mov edx, dword ptr [esi + 0384h]
mov eax, dword ptr [edx + 4]
mov dword ptr [esi + 08Ch], eax
mov ecx, edx
mov edx, dword ptr [ecx + 0Ch]
mov eax, ecx
add eax, edi
mov dword ptr [esi + 090h], edx
mov edx, dword ptr [eax]
lea ecx, [esi + 0A4h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 0384h]
mov dword ptr [esi + 09Ch], 03D4CCCCDh
mov edx, dword ptr [ecx + 024h]
mov dword ptr [esi + 0A0h], edx
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6f628b
fld dword ptr [ecx + 010h]
fdiv dword ptr ds:[unk_872364]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 098h]
jmp short loc_6f6294
loc_6f628b:
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esi + 098h], eax
loc_6f6294:
mov ecx, dword ptr [esi + 040h]
mov dl, byte ptr [esi + 036h]
mov ebp, dword ptr [esi + 01Ch]
and ecx, 0FFFFFFF7h
or ecx, 4
and dl, 7
mov dword ptr [esi + 040h], ecx
or ebp, 080000000h
or dl, 030h
push esi
lea ecx, [esi + 0138h]
mov dword ptr [esi + 01Ch], ebp
mov dword ptr [esi + 05D0h], ebx
mov dword ptr [esi + 05D4h], ebx
mov byte ptr [esi + 036h], dl
mov dword ptr [esi + 03C8h], ebx
mov byte ptr [esi + 03D0h], bl
call near ptr _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
