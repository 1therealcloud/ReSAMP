.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern sniperZoomValue:byte
extern sub_4ff900:near
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_8595f0:byte
extern unk_859a3c:byte
extern unk_862d18:byte
public _ZN21CAEVehicleAudioEntity15ProcessDummyJetER14cVehicleParams
public loc_5019aa
public loc_5019e3
public loc_5019eb
public loc_5019ff
public loc_501a0b
public loc_501a20
public loc_501a30
public loc_501a41
public loc_501a5a
public loc_501a5c
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity15ProcessDummyJetER14cVehicleParams:
mov eax, dword ptr [esp + 4]
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [eax + 010h]
fld dword ptr [esi + 049Ch]
mov ebp, ecx
mov cl, byte ptr [esi + 0424h]
fmul dword ptr ds:[sniperZoomValue]
test cl, cl
push edi
setge bl
call near ptr __ftol2
fld dword ptr [esi + 04A0h]
fmul dword ptr ds:[sniperZoomValue]
mov edi, eax
call near ptr __ftol2
mov ecx, eax
cmp di, cx
mov eax, edi
jg short loc_5019aa
mov eax, ecx
loc_5019aa:
movsx edx, ax
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_5019e3
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5019eb
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_5019eb
loc_5019e3:
fstp st(0)
fld dword ptr ds:[fOne]
loc_5019eb:
test bl, bl
jne short loc_5019ff
fstp st(0)
fld dword ptr [esi + 09C4h]
fmul dword ptr ds:[unk_862d18]
jmp short loc_501a0b
loc_5019ff:
fmul dword ptr ds:[unk_858c24]
fadd dword ptr ds:[unk_858cb0]
loc_501a0b:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_501a41
fstp st(0)
fld dword ptr ds:[fOne]
loc_501a20:
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8595f0]
fstp dword ptr [esp + 010h]
loc_501a30:
test byte ptr [esi + 0428h], 010h
jne short loc_501a5a
test bl, bl
jne short loc_501a5a
xor al, al
jmp short loc_501a5c
loc_501a41:
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_501a20
fstp st(0)
mov dword ptr [esp + 010h], 0
jmp short loc_501a30
loc_501a5a:
mov al, 1
loc_501a5c:
movsx ecx, cx
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
push 03F800000h
fild dword ptr [esp + 018h]
push 0
sub esp, 8
movsx edx, di
mov dword ptr [esp + 024h], edx
fmul dword ptr ds:[unk_859a3c]
mov edx, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp]
push ecx
push edx
push eax
mov ecx, ebp
call near ptr sub_4ff900
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
