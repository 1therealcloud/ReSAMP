.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fOne:byte
extern fZero:byte
extern sub_4ff900:near
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_8595f0:byte
extern unk_859a3c:byte
extern unk_859f80:byte
extern unk_862d08:byte
extern unk_862d18:byte
extern unk_862d20:byte
extern unk_862d24:byte
extern unk_862d28:byte
extern unk_8cbda4:byte
extern unk_8cbda8:byte
extern unk_8cbdac:byte
extern unk_8cbdb0:byte
extern unk_8cbdb4:byte
extern unk_8cbdb8:byte
extern unk_8cbdbc:byte
extern unk_8cbdc0:byte
extern unk_8cbdc4:byte
extern unk_8cbdc8:byte
extern unk_8cbdcc:byte
extern unk_8cbdd8:byte
extern unk_8cbddc:byte
extern unk_8cbde0:byte
extern unk_8cbde4:byte
extern unk_8cbde8:byte
extern unk_8cbdec:byte
extern unk_8cbdf0:byte
extern unk_8cbdf4:byte
public _ZN21CAEVehicleAudioEntity16ProcessPlayerJetER14cVehicleParams
public loc_501691
public loc_50169b
public loc_5016ac
public loc_5016e5
public loc_5016ed
public loc_501704
public loc_501710
public loc_501725
public loc_501731
public loc_501746
public loc_50175e
public loc_50178d
public loc_5017a4
public loc_5017cc
public loc_5017f4
public loc_501817
public loc_50181f
public loc_50186a
public loc_50187a
public loc_5018a9
public loc_5018b6
public loc_5018c7
public loc_5018ea
public loc_5018f2
public loc_50194d
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity16ProcessPlayerJetER14cVehicleParams:
sub esp, 8
push esi
push 013h
mov esi, ecx
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_50194d
push ebx
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 010h]
mov cl, byte ptr [eax + 0424h]
test cl, cl
setge bl
test bl, bl
jne short loc_501691
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams
jmp short loc_50169b
loc_501691:
xor eax, eax
mov word ptr [edi + 020h], ax
mov word ptr [edi + 022h], ax
loc_50169b:
mov cx, word ptr [edi + 022h]
xor eax, eax
mov ax, word ptr [edi + 020h]
cmp ax, cx
jg short loc_5016ac
mov eax, ecx
loc_5016ac:
movsx ecx, ax
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859a3c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_5016e5
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5016ed
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_5016ed
loc_5016e5:
fstp st(0)
fld dword ptr ds:[fOne]
loc_5016ed:
test bl, bl
jne short loc_501704
mov edx, dword ptr [edi + 010h]
fstp st(0)
fld dword ptr [edx + 09C4h]
fmul dword ptr ds:[unk_862d18]
jmp short loc_501710
loc_501704:
fmul dword ptr ds:[unk_858c24]
fadd dword ptr ds:[unk_858cb0]
loc_501710:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_50178d
fstp st(0)
fld dword ptr ds:[fOne]
loc_501725:
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8595f0]
loc_501731:
fcom qword ptr ds:[unk_862d08]
fnstsw ax
test ah, 041h
je short loc_501746
fstp st(0)
fld qword ptr ds:[unk_862d08]
loc_501746:
cmp word ptr [esi + 07Ch], 0
fstp dword ptr [esp + 010h]
je short loc_50175e
mov ax, word ptr ds:[unk_8cbdc4]
mov word ptr [esi + 0B4h], ax
loc_50175e:
mov ecx, dword ptr [edi + 010h]
fld dword ptr [ecx + 04C0h]
mov dword ptr [esp + 018h], 03F800000h
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_5017a4
mov ecx, dword ptr ds:[unk_8cbdd8]
mov edx, dword ptr ds:[unk_8cbddc]
jmp near ptr loc_501817
loc_50178d:
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_501725
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_501731
loc_5017a4:
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_862d28]
fnstsw ax
test ah, 5
jp short loc_5017cc
mov eax, dword ptr ds:[unk_8cbde0]
mov ecx, dword ptr ds:[unk_8cbde4]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 0Ch], ecx
jmp short loc_50181f
loc_5017cc:
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_862d24]
fnstsw ax
test ah, 5
jp short loc_5017f4
mov edx, dword ptr ds:[unk_8cbde8]
mov eax, dword ptr ds:[unk_8cbdec]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 0Ch], eax
jmp short loc_50181f
loc_5017f4:
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_862d20]
fnstsw ax
test ah, 5
jp near ptr loc_5018ea
mov ecx, dword ptr ds:[unk_8cbdf0]
mov edx, dword ptr ds:[unk_8cbdf4]
loc_501817:
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 0Ch], edx
loc_50181f:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 0B8h]
jbe near ptr loc_5018c7
mov al, byte ptr [esi + 0BCh]
test al, al
push ebp
je short loc_50187a
mov ecx, dword ptr ds:[unk_8cbdc8]
push ecx
mov byte ptr [esi + 0BCh], 0
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 4
test al, al
je short loc_50186a
mov edx, dword ptr ds:[unk_8cbda8]
mov eax, dword ptr ds:[unk_8cbda4]
push edx
push eax
jmp short loc_5018b6
loc_50186a:
mov ecx, dword ptr ds:[unk_8cbdb0]
mov edx, dword ptr ds:[unk_8cbdac]
push ecx
push edx
jmp short loc_5018b6
loc_50187a:
mov eax, dword ptr ds:[unk_8cbdcc]
push eax
mov byte ptr [esi + 0BCh], 1
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 4
test al, al
je short loc_5018a9
mov ecx, dword ptr ds:[unk_8cbdb8]
mov edx, dword ptr ds:[unk_8cbdb4]
push ecx
push edx
jmp short loc_5018b6
loc_5018a9:
mov eax, dword ptr ds:[unk_8cbdc0]
mov ecx, dword ptr ds:[unk_8cbdbc]
push eax
push ecx
loc_5018b6:
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
add eax, ebp
mov dword ptr [esi + 0B8h], eax
pop ebp
loc_5018c7:
movsx eax, word ptr [esi + 0B4h]
dec eax
xor edx, edx
test eax, eax
setl dl
dec edx
and eax, edx
mov word ptr [esi + 0B4h], ax
mov al, byte ptr [esi + 0BCh]
test al, al
jne short loc_5018f2
loc_5018ea:
mov dword ptr [esp + 0Ch], 0
loc_5018f2:
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 0Ch]
push eax
movsx eax, word ptr [edi + 020h]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [edi + 010h]
push ecx
fild dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
sub esp, 8
mov dword ptr [esp + 028h], eax
xor eax, eax
fmul dword ptr ds:[unk_859a3c]
mov al, byte ptr [edx + 0428h]
shr al, 4
fstp dword ptr [esp + 4]
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859a3c]
and eax, 0FFFFFF01h
fstp dword ptr [esp]
push ecx
push edi
push eax
mov ecx, esi
call near ptr sub_4ff900
pop edi
pop ebx
loc_50194d:
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
