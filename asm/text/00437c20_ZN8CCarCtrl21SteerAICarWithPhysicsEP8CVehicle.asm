.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern CVector__Add:near
extern CVector__Scale_0:near
extern ThePaths:byte
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCarCtrl33JoinCarWithRoadAccordingToMissionEP8CVehicle:near
extern _ZN8CCarCtrl33SteerAICarWithPhysics_OnlyMissionEP8CVehiclePfS2_S2_Pb:near
extern dotProduct:near
extern fOne:byte
extern fZero:byte
extern sub_4222a0:near
extern sub_427fe0:near
extern sub_44dd10:near
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_858cdc:byte
extern unk_858cec:byte
extern unk_859054:byte
extern unk_859058:byte
extern unk_859060:byte
extern unk_859068:byte
extern unk_859070:byte
public _ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle
public loc_437c60
public loc_437c90
public loc_437ca3
public loc_437cb4
public loc_437cee
public loc_437cfb
public loc_437d5e
public loc_437d63
public loc_437d68
public loc_437dba
public loc_437dd4
public loc_437ddc
public loc_437de2
public loc_437e2a
public loc_437e80
public loc_437e8e
public loc_437eb7
public loc_437f00
public loc_437f4c
public loc_437f63
public loc_437f8e
public loc_437fb9
public loc_437fd0
public loc_438007
public loc_43803e
public loc_438050
public loc_438058
public loc_438086
public loc_4380a2
public loc_4380be
public loc_4380e0
public loc_4380e6
public loc_438124
public loc_43814f
public loc_438167
public loc_4381a1
public loc_4381a9
public loc_4381af
public loc_4381ba
public loc_4381cc
public loc_438248
public loc_43825d
public loc_43827e
public loc_438282
public loc_4382d0
public loc_4382d8
public loc_4382e4
public loc_438310
.text segment byte public use32 'CODE'
_ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle:
sub esp, 034h
push esi
mov esi, dword ptr [esp + 03Ch]
mov al, byte ptr [esi + 0424h]
test al, al
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov byte ptr [esp + 7], 0
jl short loc_437c60
movsx eax, al
mov cl, byte ptr [eax + _ZN17CVehicleRecording9bUseCarAIE]
test cl, cl
db 0Fh,084h,070h,06h,00h,00h ; je 0x4382d0
loc_437c60:
push esi
call near ptr sub_4222a0
movsx eax, byte ptr [esi + 03BAh]
add eax, -0Fh
add esp, 4
cmp eax, 028h
mov dword ptr [esi + 0420h], 0
db 077h,032h ; ja 0x437cb4
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4382e4]
dd offset loc_4382e4
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4382d8]
dd offset loc_4382d8
loc_437c90:
mov eax, dword ptr [esi + 041Ch]
test eax, eax
jne short loc_437cb4
mov byte ptr [esi + 03BAh], 0
jmp short loc_437cb4
loc_437ca3:
mov eax, dword ptr [esi + 041Ch]
test eax, eax
jne short loc_437cb4
mov byte ptr [esi + 03BAh], 02Ah
loc_437cb4:
mov al, byte ptr [esi + 03DCh]
test al, 1
push ebx
push edi
je near ptr loc_437d68
mov eax, dword ptr [esi + 014h]
xor bl, bl
test eax, eax
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 018h], 03E4CCCCDh
lea edi, [eax + 030h]
jne short loc_437d5e
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_437cee:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_437d63
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_437cfb:
fld dword ptr [edi + 4]
sub esp, 010h
fadd dword ptr ds:[unk_859070]
fstp dword ptr [esp + 0Ch]
fld dword ptr [edx + 4]
fsub dword ptr ds:[unk_859070]
fstp dword ptr [esp + 8]
fld dword ptr [ecx]
mov ecx, offset ThePaths
fadd dword ptr ds:[unk_859070]
fstp dword ptr [esp + 4]
fld dword ptr [eax]
fsub dword ptr ds:[unk_859070]
fstp dword ptr [esp]
call near ptr sub_44dd10
test al, al
db 0Fh,084h,03Dh,05h,00h,00h ; je 0x43827e
mov dl, byte ptr [esi + 03DCh]
and dl, 0FEh
push esi
mov byte ptr [esi + 03DCh], dl
call near ptr _ZN8CCarCtrl33JoinCarWithRoadAccordingToMissionEP8CVehicle
add esp, 4
db 0E9h,020h,05h,00h,00h ; jmp 0x43827e
loc_437d5e:
lea edx, [eax + 030h]
jmp short loc_437cee
loc_437d63:
add eax, 030h
jmp short loc_437cfb
loc_437d68:
test al, 2
je short loc_437dba
mov cl, byte ptr [esi + 03BAh]
cmp cl, 0Bh
je short loc_437dba
test cl, cl
je short loc_437dba
mov ecx, dword ptr [esi + 0394h]
mov byte ptr [esi + 03BBh], 016h
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 07D0h
and al, 0FDh
mov byte ptr [esi + 03DCh], al
mov eax, dword ptr [esi + 0390h]
mov dword ptr [esi + 03BCh], edx
mov dword ptr [esi + 0394h], eax
mov dword ptr [esi + 0390h], ecx
mov dword ptr [esi + 0398h], eax
loc_437dba:
mov al, byte ptr [esi + 03BBh]
movsx ecx, al
dec ecx
cmp ecx, 017h
db 0Fh,087h,090h,04h,00h,00h ; ja 0x43825d
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x438310]
dd offset loc_438310
loc_437dd4:
fld dword ptr ds:[unk_858cc4]
jmp short loc_437de2
loc_437ddc:
fld dword ptr ds:[fOne]
loc_437de2:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esi + 03BCh]
xor bl, bl
cmp eax, ecx
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 010h], 0
jbe near ptr loc_438282
mov byte ptr [esi + 03BBh], bl
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03ACh], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03B0h], edx
jmp near ptr loc_438282
loc_437e2a:
lea eax, [esp + 0Fh]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 01Ch]
push eax
push esi
call near ptr _ZN8CCarCtrl33SteerAICarWithPhysics_OnlyMissionEP8CVehiclePfS2_S2_Pb
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 014h]
fchs
add ecx, 010h
fstp dword ptr [esp + 024h]
push ecx
lea edx, [esi + 044h]
push edx
xor bl, bl
call near ptr dotProduct
fcomp dword ptr ds:[unk_858cec]
add esp, 01Ch
fnstsw ax
test ah, 041h
jne short loc_437e80
fld dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 014h], 0
jmp short loc_437e8e
loc_437e80:
fld dword ptr ds:[fZero]
mov dword ptr [esp + 014h], 0BF000000h
loc_437e8e:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 03BCh]
jbe near ptr loc_438282
mov byte ptr [esi + 03BBh], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03ACh], ecx
jmp near ptr loc_438282
loc_437eb7:
push esi
mov dword ptr [esp + 018h], 0BF400000h
mov dword ptr [esp + 01Ch], 0
xor bl, bl
call near ptr sub_427fe0
fstp dword ptr [esp + 014h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esi + 03BCh]
add esp, 4
cmp edx, eax
jbe near ptr loc_43827e
mov byte ptr [esi + 03BBh], bl
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03ACh], eax
jmp near ptr loc_43827e
loc_437f00:
push esi
mov dword ptr [esp + 018h], 0BF400000h
mov dword ptr [esp + 01Ch], 0
xor bl, bl
call near ptr sub_427fe0
fchs
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esi + 03BCh]
add esp, 4
cmp ecx, eax
jbe near ptr loc_43827e
mov byte ptr [esi + 03BBh], bl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03ACh], edx
jmp near ptr loc_43827e
loc_437f4c:
mov bl, 1
mov dword ptr [esp + 010h], 03F800000h
mov dword ptr [esp + 014h], 0
jmp near ptr loc_4381a9
loc_437f63:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fld dword ptr ds:[fZero]
mov eax, dword ptr [esi + 03BCh]
mov bl, 1
mov dword ptr [esp + 010h], 0BF800000h
mov dword ptr [esp + 014h], 0
cmp ecx, eax
jmp near ptr loc_4381ba
loc_437f8e:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fld dword ptr ds:[fZero]
mov eax, dword ptr [esi + 03BCh]
mov bl, 1
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
cmp edx, eax
jmp near ptr loc_4381ba
loc_437fb9:
xor bl, bl
mov dword ptr [esp + 010h], 03F800000h
mov dword ptr [esp + 014h], 03F800000h
jmp near ptr loc_4381a9
loc_437fd0:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fld dword ptr ds:[fZero]
mov eax, dword ptr [esi + 03BCh]
xor bl, bl
cmp ecx, eax
mov dword ptr [esp + 010h], 0BF800000h
mov dword ptr [esp + 014h], 03F800000h
jbe near ptr loc_438282
mov byte ptr [esi + 03BBh], bl
jmp near ptr loc_438282
loc_438007:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fld dword ptr ds:[fZero]
mov eax, dword ptr [esi + 03BCh]
xor bl, bl
cmp edx, eax
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 03F000000h
jbe near ptr loc_438282
mov byte ptr [esi + 03BBh], bl
jmp near ptr loc_438282
loc_43803e:
xor bl, bl
cmp al, 0Bh
mov dword ptr [esp + 010h], 0BE800000h
je short loc_438050
cmp al, 015h
jne short loc_438058
loc_438050:
mov dword ptr [esp + 010h], 03E800000h
loc_438058:
mov ecx, dword ptr [esi + 03BCh]
fld dword ptr ds:[unk_858cdc]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea edi, [ecx - 04E2h]
cmp edx, edi
mov dword ptr [esp + 014h], 0
jbe short loc_438086
fld dword ptr [esp + 010h]
fchs
fstp dword ptr [esp + 010h]
loc_438086:
cmp edx, ecx
jbe near ptr loc_438282
cmp al, 014h
je short loc_4380a2
cmp al, 015h
je short loc_4380a2
mov byte ptr [esi + 03BBh], 0
jmp near ptr loc_438282
loc_4380a2:
mov byte ptr [esi + 03BBh], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0FA0h
mov dword ptr [esi + 03BCh], eax
jmp near ptr loc_438282
loc_4380be:
mov ecx, dword ptr [esi + 03BCh]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
xor bl, bl
cmp edx, ecx
mov dword ptr [esp + 014h], 0
jbe short loc_4380e0
fld dword ptr ds:[fOne]
jmp short loc_4380e6
loc_4380e0:
fld dword ptr ds:[fZero]
loc_4380e6:
fld dword ptr [esi + 0494h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_438124
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul qword ptr ds:[unk_859068]
fadd dword ptr [esi + 0494h]
fld qword ptr ds:[unk_859060]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_43814f
fstp st(0)
fld qword ptr ds:[unk_859060]
jmp short loc_43814f
loc_438124:
fld dword ptr [esi + 0494h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul qword ptr ds:[unk_859068]
fsubp st(1), st(0)
fld qword ptr ds:[unk_859058]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_43814f
fstp st(0)
fld qword ptr ds:[unk_859058]
loc_43814f:
cmp edx, ecx
fstp dword ptr [esp + 010h]
jbe near ptr loc_438282
mov byte ptr [esi + 03BBh], 0
jmp near ptr loc_438282
loc_438167:
mov ecx, dword ptr [esi + 014h]
add ecx, 010h
push ecx
lea edx, [esi + 044h]
push edx
xor bl, bl
mov dword ptr [esp + 018h], 0
call near ptr dotProduct
fcomp dword ptr ds:[unk_858b1c]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_4381a1
fld dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 014h], 0
jmp short loc_4381af
loc_4381a1:
mov dword ptr [esp + 014h], 0BF000000h
loc_4381a9:
fld dword ptr ds:[fZero]
loc_4381af:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 03BCh]
loc_4381ba:
jbe near ptr loc_438282
mov byte ptr [esi + 03BBh], 0
jmp near ptr loc_438282
loc_4381cc:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [esi + 0494h]
fmul dword ptr ds:[unk_859054]
push ecx
lea edx, [esp + 020h]
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp]
push edx
mov ecx, esi
xor bl, bl
mov dword ptr [esp + 01Ch], 03F800000h
mov dword ptr [esp + 020h], 0
lea edi, [esi + 044h]
call near ptr CPlaceable__getTopVector
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Scale_0
push eax
lea ecx, [esp + 044h]
push edi
push ecx
call near ptr CVector__Add
mov edx, dword ptr [eax]
mov dword ptr [edi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [esi + 03BCh]
mov dword ptr [edi + 8], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 018h
cmp eax, ecx
jbe short loc_43827e
mov byte ptr [esi + 03BBh], bl
jmp short loc_43827e
loc_438248:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 03BCh]
jbe short loc_43825d
mov byte ptr [esi + 03BBh], 0
loc_43825d:
lea edx, [esp + 0Fh]
push edx
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 01Ch]
push edx
push esi
call near ptr _ZN8CCarCtrl33SteerAICarWithPhysics_OnlyMissionEP8CVehiclePfS2_S2_Pb
mov bl, byte ptr [esp + 023h]
add esp, 014h
loc_43827e:
fld dword ptr [esp + 018h]
loc_438282:
mov eax, dword ptr [esp + 010h]
fstp dword ptr [esi + 04A0h]
shl bl, 5
mov dword ptr [esi + 0494h], eax
mov al, byte ptr [esi + 0428h]
xor bl, al
and bl, 020h
mov cl, al
xor cl, bl
cmp word ptr [esi + 022h], 021Bh
mov byte ptr [esi + 0428h], cl
mov ecx, dword ptr [esp + 014h]
pop edi
mov dword ptr [esi + 049Ch], ecx
pop ebx
jne short loc_4382d0
mov eax, dword ptr [esp + 8]
mov edx, ecx
mov dword ptr [esi + 0994h], edx
mov dword ptr [esi + 0988h], eax
loc_4382d0:
pop esi
add esp, 034h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4382d8:
dd offset loc_437c90
dd offset loc_437ca3
dd offset loc_437cb4
loc_4382e4:
db 00h,00h,00h,00h,00h,02h,02h,02h,02h,02h,02h,02h,00h,00h,00h,00h
db 00h,00h,02h,02h,02h,02h,00h,02h,01h,02h,02h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,00h,00h,00h,00h,08Dh,049h,00h
loc_438310:
dd offset loc_437dd4
dd offset loc_43825d
dd offset loc_437e2a
dd offset loc_437f4c
dd offset loc_437f63
dd offset loc_437f8e
dd offset loc_437fb9
dd offset loc_437fd0
dd offset loc_438007
dd offset loc_43803e
dd offset loc_43803e
dd offset loc_43825d
dd offset loc_437eb7
dd offset loc_437f00
dd offset loc_438248
dd offset loc_438248
dd offset loc_438248
dd offset loc_438248
dd offset loc_4380be
dd offset loc_43803e
dd offset loc_43803e
dd offset loc_438167
dd offset loc_4381cc
dd offset loc_437ddc
.text ends
end
