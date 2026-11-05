.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN17CVehicleRecording13PlaybackIndexE:byte
extern _ZN17CVehicleRecording13PlaybackSpeedE:byte
extern _ZN17CVehicleRecording15bPlaybackPausedE:byte
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording18PlaybackBufferSizeE:byte
extern _ZN17CVehicleRecording21StopPlaybackWithIndexEi:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_427fe0:near
extern sub_4325c0:near
extern unk_85862c:byte
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_858c48:byte
extern unk_858c80:byte
extern unk_858c84:byte
extern unk_858ca0:byte
extern unk_858eac:byte
extern unk_85901c:byte
public _ZN8CCarCtrl42SteerAICarWithPhysicsFollowPreRecordedPathEP8CVehiclePfS2_S2_Pb
public loc_432e1a
public loc_432e57
public loc_432e8c
public loc_432ebf
public loc_432f01
public loc_432f04
public loc_432f14
public loc_432f79
public loc_432fd0
public loc_432fe7
public loc_433000
public loc_43301c
public loc_433020
public loc_43305c
public loc_4330a1
public loc_4330a4
public loc_4330bd
public loc_4330c5
public loc_4330c7
public loc_4330e7
public loc_4330e9
public loc_4330fc
public loc_4330fe
public loc_43315d
public loc_4331c6
public loc_4331cc
public loc_4331e9
public loc_4331f1
public loc_433218
public loc_43321a
public loc_433233
.text segment byte public use32 'CODE'
_ZN8CCarCtrl42SteerAICarWithPhysicsFollowPreRecordedPathEP8CVehiclePfS2_S2_Pb:
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 024h]
push edi
movsx edi, byte ptr [esi + 0424h]
test edi, edi
mov dword ptr [esp + 028h], edi
jge short loc_432e1a
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax], 0
mov eax, dword ptr [esp + 038h]
mov dword ptr [ecx], 0
mov dword ptr [edx], 0
mov byte ptr [eax], 0
pop edi
mov byte ptr [esi + 03BAh], 0Bh
pop esi
add esp, 01Ch
ret
loc_432e1a:
mov ecx, dword ptr [edi*4 + _ZN17CVehicleRecording15pPlaybackBufferE]
test ecx, ecx
jne short loc_432e57
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [ecx], 0
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edx], 0
mov dword ptr [eax], 0
mov byte ptr [ecx], 0
pop edi
mov byte ptr [esi + 03BAh], 0Bh
pop esi
add esp, 01Ch
ret
loc_432e57:
mov al, byte ptr [edi + _ZN17CVehicleRecording15bPlaybackPausedE]
test al, al
je short loc_432e8c
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx], 0
mov edx, dword ptr [esp + 038h]
mov dword ptr [eax], 0
pop edi
mov dword ptr [ecx], 03F000000h
mov byte ptr [edx], 0
pop esi
add esp, 01Ch
ret
loc_432e8c:
push ebx
mov ebx, dword ptr [edi*4 + _ZN17CVehicleRecording13PlaybackIndexE]
mov eax, dword ptr [ebx + ecx*1 + 018h]
fld dword ptr [ebx + ecx*1 + 014h]
fld dword ptr [ebx + ecx*1 + 01Ch]
push ebp
lea ebp, [edi*4 + _ZN17CVehicleRecording13PlaybackIndexE]
add ebx, ecx
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 01Ch]
lea edx, [eax + 030h]
jne short loc_432ebf
lea edx, [esi + 4]
loc_432ebf:
test eax, eax
fsubr dword ptr [edx]
fld dword ptr [edx + 4]
fsub dword ptr [esp + 018h]
fld dword ptr [edx + 8]
fsub dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [ebx + 034h]
fld dword ptr [ebx + 038h]
fstp dword ptr [esp + 018h]
fld dword ptr [ebx + 03Ch]
fstp dword ptr [esp + 01Ch]
je short loc_432f01
add eax, 030h
jmp short loc_432f04
loc_432f01:
lea eax, [esi + 4]
loc_432f04:
fsubr dword ptr [eax]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 01Ch]
loc_432f14:
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fld st(1)
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jnp near ptr loc_43301c
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jnp near ptr loc_433020
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_4330bd
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_432f79:
fld dword ptr [ebx + 018h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ebx + 014h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esp + 038h]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
push 040000000h
push eax
push ecx
push 0
push esi
call near ptr sub_4325c0
fsub dword ptr [esp + 04Ch]
add esp, 01Ch
fcom dword ptr ds:[_minusPi]
fst dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jp short loc_432fe7
jmp short loc_432fd0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_432fd0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_432fd0
fst dword ptr [esp + 030h]
loc_432fe7:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne near ptr loc_4330c5
jmp short loc_433000
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_433000:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_433000
fstp dword ptr [esp + 030h]
jmp near ptr loc_4330c7
loc_43301c:
fstp st(0)
fstp st(0)
loc_433020:
mov eax, dword ptr [ebp]
mov edx, dword ptr [edi*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE]
add eax, 020h
sub edx, 020h
cmp eax, edx
mov dword ptr [ebp], eax
jae near ptr loc_433233
fld dword ptr [eax + ecx*1 + 014h]
mov edi, dword ptr [esi + 014h]
test edi, edi
fld dword ptr [eax + ecx*1 + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + ecx*1 + 01Ch]
lea edx, [edi + 030h]
fstp dword ptr [esp + 01Ch]
jne short loc_43305c
lea edx, [esi + 4]
loc_43305c:
test edi, edi
fsubr dword ptr [edx]
fld dword ptr [edx + 4]
fsub dword ptr [esp + 018h]
fld dword ptr [edx + 8]
fsub dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [eax + ecx*1 + 034h]
fld dword ptr [eax + ecx*1 + 038h]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + ecx*1 + 03Ch]
fstp dword ptr [esp + 028h]
je short loc_4330a1
add edi, 030h
jmp short loc_4330a4
loc_4330a1:
lea edi, [esi + 4]
loc_4330a4:
fsubr dword ptr [edi]
fld dword ptr [edi + 4]
fsub dword ptr [esp + 024h]
fld dword ptr [edi + 8]
mov edi, dword ptr [esp + 030h]
fsub dword ptr [esp + 028h]
jmp near ptr loc_432f14
loc_4330bd:
add eax, 030h
jmp near ptr loc_432f79
loc_4330c5:
fstp st(0)
loc_4330c7:
push esi
call near ptr sub_427fe0
fld st(0)
fchs
add esp, 4
fld dword ptr [esp + 030h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4330e7
fstp dword ptr [esp + 030h]
jmp short loc_4330e9
loc_4330e7:
fstp st(0)
loc_4330e9:
fld dword ptr [esp + 030h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4330fc
fstp dword ptr [esp + 030h]
jmp short loc_4330fe
loc_4330fc:
fstp st(0)
loc_4330fe:
movsx edx, word ptr [ebx + 6]
movsx eax, word ptr [ebx + 4]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
cmp dword ptr [ebp], 0320h
fmul dword ptr ds:[unk_858eac]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858eac]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fmul dword ptr [edi*4 + _ZN17CVehicleRecording13PlaybackSpeedE]
fmul dword ptr ds:[unk_858b34]
ja short loc_43315d
fcom dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
je short loc_43315d
fstp st(0)
fld dword ptr ds:[unk_858c80]
loc_43315d:
fld dword ptr [esi + 048h]
mov ecx, dword ptr [esp + 03Ch]
fld dword ptr [esi + 044h]
mov dword ptr [ecx], 0
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 010h]
fsub dword ptr [esp + 010h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4331f1
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_4331cc
fmul dword ptr ds:[unk_858c84]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4331c6
fstp st(0)
fld dword ptr ds:[fOne]
loc_4331c6:
mov ecx, dword ptr [esp + 038h]
jmp short loc_433218
loc_4331cc:
fmul dword ptr ds:[unk_858c48]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4331e9
fstp st(0)
fld dword ptr ds:[fOne]
loc_4331e9:
mov edx, dword ptr [esp + 038h]
fstp dword ptr [edx]
jmp short loc_43321a
loc_4331f1:
fmul dword ptr ds:[unk_85901c]
mov eax, dword ptr [esp + 038h]
fld dword ptr ds:[unk_858b8c]
mov dword ptr [eax], 0
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_433218
fstp st(0)
fld dword ptr ds:[unk_858b8c]
loc_433218:
fstp dword ptr [ecx]
loc_43321a:
fld dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 040h]
fstp dword ptr [ecx]
pop ebp
pop ebx
pop edi
mov byte ptr [edx], 0
pop esi
add esp, 01Ch
ret
loc_433233:
push edi
call near ptr _ZN17CVehicleRecording21StopPlaybackWithIndexEi
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 038h]
add esp, 4
mov byte ptr [esi + 0424h], 0FFh
mov dword ptr [eax], 0
mov eax, dword ptr [esp + 040h]
pop ebp
mov dword ptr [ecx], 0
pop ebx
mov dword ptr [edx], 0
mov byte ptr [eax], 0
pop edi
mov byte ptr [esi + 03BAh], 0Bh
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
