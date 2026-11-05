.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_859014:byte
extern unk_859ef8:byte
extern unk_8cc048:byte
extern unk_8cc04c:byte
extern unk_8cc050:byte
extern unk_8cc054:byte
extern unk_8cc058:byte
extern unk_8cc05c:byte
extern unk_8cc060:byte
extern unk_8cc064:byte
extern unk_8cc068:byte
extern unk_8cc06c:byte
extern unk_8cc070:byte
extern unk_8cc074:byte
extern unk_8cc078:byte
extern unk_8cc07c:byte
extern unk_8cc080:byte
extern unk_8cc084:byte
extern unk_8cc088:byte
extern unk_8cc08c:byte
extern unk_8cc090:byte
extern unk_8cc094:byte
extern unk_8cc098:byte
extern unk_8cc09c:byte
extern unk_8cc0a0:byte
public _ZN21CAEVehicleAudioEntity18ProcessMovingPartsER14cVehicleParams
public loc_4fb297
public loc_4fb2e1
public loc_4fb2e9
public loc_4fb319
public loc_4fb33a
public loc_4fb368
public loc_4fb3ab
public loc_4fb3d1
public loc_4fb414
public loc_4fb43b
public loc_4fb47d
public loc_4fb4a4
public loc_4fb4e7
public loc_4fb50a
public loc_4fb54c
public loc_4fb56e
public loc_4fb5a5
public loc_4fb5d5
public loc_4fb5dc
public loc_4fb5de
public loc_4fb5e1
public loc_4fb5e8
public loc_4fb600
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity18ProcessMovingPartsER14cVehicleParams:
push ecx
mov edx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov ecx, dword ptr [edx + 010h]
mov ax, word ptr [ecx + 022h]
cmp ax, 01BBh
je short loc_4fb297
cmp ax, 01E6h
je short loc_4fb297
cmp ax, 0196h
je short loc_4fb297
cmp ax, 020Ch
je short loc_4fb297
cmp ax, 0250h
je short loc_4fb297
cmp ax, 0212h
db 0Fh,085h,04Ah,03h,00h,00h ; jne 0x4fb5e1
loc_4fb297:
movzx eax, word ptr [ecx + 086Eh]
movzx ecx, word ptr [ecx + 086Ch]
sub ecx, eax
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fdiv dword ptr ds:[unk_8cc050]
fld st(0)
fabs
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4fb2e1
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4fb2e9
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4fb2e9
loc_4fb2e1:
fstp st(0)
fld dword ptr ds:[fOne]
loc_4fb2e9:
fcom dword ptr [esi + 0238h]
fnstsw ax
test ah, 041h
jne short loc_4fb319
fld dword ptr ds:[unk_8cc048]
fadd dword ptr [esi + 0238h]
fstp dword ptr [esp + 0Ch]
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_4fb33a
fstp st(0)
fld dword ptr [esp + 0Ch]
jmp short loc_4fb33a
loc_4fb319:
fld dword ptr [esi + 0238h]
fsub dword ptr ds:[unk_8cc04c]
fstp dword ptr [esp + 0Ch]
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_4fb33a
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_4fb33a:
fstp dword ptr [esi + 0238h]
mov edx, dword ptr [edx + 010h]
movsx eax, word ptr [edx + 022h]
add eax, 0FFFFFE6Ah
cmp eax, 0BAh
db 0Fh,087h,07Eh,02h,00h,00h ; ja 0x4fb5d5
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4fb600]
dd offset loc_4fb600
push ebx
push ebp
push edi
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4fb5e8]
dd offset loc_4fb5e8
loc_4fb368:
fcomp qword ptr ds:[unk_859ef8]
mov edi, 013h
mov ebx, 08Ah
mov ebp, 0Fh
fnstsw ax
test ah, 041h
jne short loc_4fb3ab
mov edx, dword ptr [esi + 0238h]
mov ecx, dword ptr ds:[unk_8cc06c]
push edx
mov dword ptr [esp + 014h], ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc064]
jmp near ptr loc_4fb56e
loc_4fb3ab:
mov ecx, dword ptr [esi + 0238h]
mov eax, dword ptr ds:[unk_8cc070]
push ecx
mov dword ptr [esp + 014h], eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc068]
jmp near ptr loc_4fb56e
loc_4fb3d1:
fcomp qword ptr ds:[unk_859ef8]
mov edi, 013h
mov ebx, 08Ah
mov ebp, 0Fh
fnstsw ax
test ah, 041h
jne short loc_4fb414
mov eax, dword ptr [esi + 0238h]
mov edx, dword ptr ds:[unk_8cc07c]
push eax
mov dword ptr [esp + 014h], edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc074]
jmp near ptr loc_4fb56e
loc_4fb414:
mov edx, dword ptr [esi + 0238h]
mov ecx, dword ptr ds:[unk_8cc080]
push edx
mov dword ptr [esp + 014h], ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc078]
jmp near ptr loc_4fb56e
loc_4fb43b:
fcomp qword ptr ds:[unk_859ef8]
mov edi, 013h
mov ebx, 08Ah
mov ebp, 0Fh
fnstsw ax
test ah, 041h
jne short loc_4fb47d
mov ecx, dword ptr [esi + 0238h]
mov eax, dword ptr ds:[unk_8cc08c]
push ecx
mov dword ptr [esp + 014h], eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc084]
jmp near ptr loc_4fb56e
loc_4fb47d:
mov eax, dword ptr [esi + 0238h]
mov edx, dword ptr ds:[unk_8cc090]
push eax
mov dword ptr [esp + 014h], edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc088]
jmp near ptr loc_4fb56e
loc_4fb4a4:
fcomp qword ptr ds:[unk_859ef8]
mov edi, 013h
mov ebx, 08Ah
mov ebp, 0Fh
fnstsw ax
test ah, 041h
jne short loc_4fb4e7
mov edx, dword ptr [esi + 0238h]
mov ecx, dword ptr ds:[unk_8cc09c]
push edx
mov dword ptr [esp + 014h], ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc094]
jmp near ptr loc_4fb56e
loc_4fb4e7:
mov ecx, dword ptr [esi + 0238h]
mov eax, dword ptr ds:[unk_8cc0a0]
push ecx
mov dword ptr [esp + 014h], eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc098]
jmp short loc_4fb56e
loc_4fb50a:
fcomp qword ptr ds:[unk_859ef8]
mov di, word ptr [esi + 0E0h]
mov ebx, 039h
mov ebp, 2
fnstsw ax
test ah, 041h
jne short loc_4fb54c
mov eax, dword ptr [esi + 0238h]
mov edx, dword ptr ds:[unk_8cc05c]
push eax
mov dword ptr [esp + 014h], edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc054]
jmp short loc_4fb56e
loc_4fb54c:
mov edx, dword ptr [esi + 0238h]
mov ecx, dword ptr ds:[unk_8cc060]
push edx
mov dword ptr [esp + 014h], ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_8cc058]
loc_4fb56e:
fst dword ptr [esp + 01Ch]
add esp, 4
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jne short loc_4fb5a5
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
push 03FC00000h
push eax
push ecx
push ebp
push ebx
push edi
push 0Bh
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
pop edi
pop ebp
pop ebx
pop esi
pop ecx
ret 4
loc_4fb5a5:
mov ecx, dword ptr [esi + 0140h]
test ecx, ecx
je short loc_4fb5de
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0140h]
call near ptr _ZN8CAESound9StopSoundEv
pop edi
pop ebp
pop ebx
mov dword ptr [esi + 0140h], 0
pop esi
pop ecx
ret 4
loc_4fb5d5:
fstp st(0)
pop esi
pop ecx
ret 4
loc_4fb5dc:
fstp st(0)
loc_4fb5de:
pop edi
pop ebp
pop ebx
loc_4fb5e1:
pop esi
pop ecx
ret 4
mov edi, edi
loc_4fb5e8:
dd offset loc_4fb43b
dd offset loc_4fb368
dd offset loc_4fb3d1
dd offset loc_4fb50a
dd offset loc_4fb4a4
dd offset loc_4fb5dc
loc_4fb600:
db 00h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,01h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 02h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,03h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
.text ends
end
