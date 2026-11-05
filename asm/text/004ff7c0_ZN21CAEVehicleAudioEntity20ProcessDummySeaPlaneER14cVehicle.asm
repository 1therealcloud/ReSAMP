.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_4ff7c0:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_4f93c0:near
extern unk_858cc4:byte
extern unk_859000:byte
extern unk_8595f0:byte
extern unk_862d08:byte
extern unk_862d1c:byte
public _ZN21CAEVehicleAudioEntity20ProcessDummySeaPlaneER14cVehicleParams
public loc_4ff800
public loc_4ff814
public loc_4ff855
public loc_4ff861
public loc_4ff876
public loc_4ff8ae
public loc_4ff8d3
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity20ProcessDummySeaPlaneER14cVehicleParams:
push -1
push offset _eh_handler_4ff7c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push ebx
push esi
xor esi, esi
push edi
mov edi, ecx
mov dword ptr [esp + 04Ch], esi
mov dword ptr [esp + 050h], esi
mov ebx, dword ptr [esp + 064h]
mov eax, dword ptr [ebx + 010h]
test byte ptr [eax + 0428h], 010h
mov dword ptr [esp + 05Ch], esi
jne short loc_4ff814
jmp short loc_4ff800
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ff800:
push esi
mov ecx, edi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc esi
cmp si, 0Ch
jl short loc_4ff800
jmp near ptr loc_4ff8ae
loc_4ff814:
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4ff8ae
mov ebx, dword ptr [ebx + 010h]
fld dword ptr [ebx + 05A4h]
fmul dword ptr ds:[unk_862d1c]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne near ptr loc_4ff8d3
fstp st(0)
fld dword ptr ds:[fOne]
loc_4ff855:
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8595f0]
loc_4ff861:
fcom qword ptr ds:[unk_862d08]
fnstsw ax
test ah, 041h
je short loc_4ff876
fstp st(0)
fld qword ptr ds:[unk_862d08]
loc_4ff876:
fstp dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 064h]
push ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
push 03F800000h
fadd dword ptr ds:[unk_859000]
mov ecx, edi
fstp dword ptr [esp + 068h]
mov edx, dword ptr [esp + 068h]
push edx
push 011h
push 013h
push 3
call near ptr sub_4f93c0
loc_4ff8ae:
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 05Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 054h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 054h
ret 4
loc_4ff8d3:
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp near ptr loc_4ff855
fstp st(0)
fld dword ptr ds:[fZero]
jmp near ptr loc_4ff861
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
