.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming22SetModelTxdIsDeletableEi:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN6CTrain13SetTrainSpeedEPS_f:near
extern _ZN6CTrain13aStationCoorsE:byte
extern _ZN6CTrain18CreateMissionTrainE7CVectorbjPPS_S2_iib:near
extern _ZN6CTrain20bDisableRandomTrainsE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN8CWeather13WeatherRegionE:byte
extern _rand:near
extern _tracksDatLineCount_iNumberOfTrackNodes:byte
extern _trainCarriageModels:byte
extern pTrackNodes:byte
extern sub_6f5ba0:near
extern sub_72d9f0:near
extern unk_858b34:byte
extern unk_858b44:byte
extern unk_858c48:byte
extern unk_858f98:byte
extern unk_858fd8:byte
extern unk_863994:byte
extern unk_8724f4:byte
extern unk_8724f8:byte
extern unk_8d4940:byte
extern unk_8e4cd0:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c37ffc:byte
extern unk_c38000:byte
extern unk_c38004:byte
extern unk_c38008:byte
extern unk_c3800c:byte
extern unk_c38064:byte
extern unk_c38068:byte
public _ZN6CTrain27DoTrainGenerationAndRemovalEv
public loc_6f7935
public loc_6f7972
public loc_6f797d
public loc_6f7995
public loc_6f79a2
public loc_6f79f0
public loc_6f7a50
public loc_6f7a5d
public loc_6f7a6b
public loc_6f7a70
public loc_6f7ab3
public loc_6f7ab5
public loc_6f7ac3
public loc_6f7ae0
public loc_6f7ae8
public loc_6f7b23
public loc_6f7b43
public loc_6f7b55
public loc_6f7b63
public loc_6f7b68
public loc_6f7ccb
public loc_6f7cdc
public loc_6f7ce0
public loc_6f7d05
public loc_6f7d0f
public loc_6f7d29
public loc_6f7d40
public loc_6f7d5b
public loc_6f7d6d
public loc_6f7d87
public loc_6f7d8c
public loc_6f7ebb
public loc_6f7ef3
public loc_6f7f0b
public loc_6f7f16
public loc_6f7f1c
public loc_6f7f7d
public loc_6f7f81
public loc_6f7fa0
public loc_6f7fcd
public loc_6f80a6
public loc_6f80bc
public loc_6f80c7
public loc_6f80cd
public loc_6f812c
public loc_6f8158
public loc_6f8160
.text segment byte public use32 'CODE'
_ZN6CTrain27DoTrainGenerationAndRemovalEv:
mov eax, 057619F1h
mul dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
mov ecx, edx
mov eax, 057619F1h
mul dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 040h
push ebx
push ebp
shr ecx, 6
shr edx, 6
cmp edx, ecx
push esi
push edi
je short loc_6f797d
mov byte ptr ds:[unk_c38068], 0
mov esi, offset _ZN6CTrain13aStationCoorsE
loc_6f7935:
lea edx, [esp + 02Ch]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi]
fsub dword ptr [eax]
add esp, 8
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 5
jp short loc_6f7972
mov byte ptr ds:[unk_c38068], 1
loc_6f7972:
add esi, 0Ch
cmp esi, offset unk_8d4940
jl short loc_6f7935
loc_6f797d:
mov al, byte ptr ds:[unk_c38068]
test al, al
je short loc_6f7995
mov ecx, 1
mov dword ptr [esp + 018h], 042C80000h
jmp short loc_6f79a2
loc_6f7995:
mov ecx, 03B6h
mov dword ptr [esp + 018h], 0428C0000h
loc_6f79a2:
mov eax, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
xor edx, edx
div ecx
xor edx, edx
mov esi, eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
div ecx
cmp eax, esi
je near ptr loc_6f8160
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ebp, dword ptr [eax + 8]
test ebp, ebp
mov byte ptr [esp + 013h], 0
mov dword ptr [esp + 01Ch], eax
je near ptr loc_6f7ae8
mov eax, ebp
imul eax, eax, 0A18h
mov dword ptr [esp + 014h], eax
jmp short loc_6f79f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f79f0:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
sub ecx, 0A18h
dec ebp
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [eax + 4]
cmp byte ptr [ecx + ebp*1], 0
js near ptr loc_6f7ae0
mov edx, dword ptr [esp + 01Ch]
mov esi, dword ptr [edx]
add esi, dword ptr [esp + 014h]
je near ptr loc_6f7ae0
cmp dword ptr [esi + 0594h], 6
jne near ptr loc_6f7ae0
mov al, byte ptr [esi + 05B8h]
test al, 8
je near ptr loc_6f7ae0
test al, 020h
jne near ptr loc_6f7ae0
mov byte ptr [esp + 013h], 1
mov edi, esi
mov bl, 1
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f7a50:
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6f7a5d
lea ecx, [edi + 4]
loc_6f7a5d:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6f7a6b
add eax, 030h
jmp short loc_6f7a70
loc_6f7a6b:
mov eax, offset unk_b6f02c
loc_6f7a70:
fld dword ptr [eax]
push 0
fsub dword ptr [ecx]
push -1
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 038h]
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
je short loc_6f7ab3
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fsqrt
fcomp dword ptr ds:[unk_863994]
fnstsw ax
test ah, 5
jp short loc_6f7ab5
loc_6f7ab3:
xor bl, bl
loc_6f7ab5:
mov edi, dword ptr [edi + 05D4h]
test edi, edi
jne short loc_6f7a50
test bl, bl
je short loc_6f7ae0
loc_6f7ac3:
mov edi, dword ptr [esi + 05D4h]
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
test edi, edi
mov esi, edi
jne short loc_6f7ac3
loc_6f7ae0:
test ebp, ebp
jne near ptr loc_6f79f0
loc_6f7ae8:
mov al, byte ptr ds:[_ZN6CTrain20bDisableRandomTrainsE]
test al, al
jne near ptr loc_6f8160
mov eax, dword ptr ds:[unk_c3800c]
sub eax, 0
je near ptr loc_6f7d6d
dec eax
jne near ptr loc_6f8160
mov ecx, dword ptr ds:[unk_c38000]
mov esi, ecx
shl esi, 6
add esi, offset _trainCarriageModels
mov eax, dword ptr [esi]
test eax, eax
mov dl, 1
je short loc_6f7b55
loc_6f7b23:
lea edi, [eax + eax*4]
cmp byte ptr [edi*4 + unk_8e4cd0], 1
je short loc_6f7b43
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov ecx, dword ptr ds:[unk_c38000]
add esp, 8
xor dl, dl
loc_6f7b43:
mov eax, dword ptr [esi + 4]
add esi, 4
test eax, eax
jne short loc_6f7b23
test dl, dl
je near ptr loc_6f8160
loc_6f7b55:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6f7b63
add eax, 030h
jmp short loc_6f7b68
loc_6f7b63:
mov eax, offset unk_b6f02c
loc_6f7b68:
mov edx, dword ptr [eax]
mov esi, dword ptr ds:[unk_c37ffc]
mov edi, dword ptr [esi*4 + pTrackNodes]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], edx
mov edx, dword ptr ds:[unk_c38008]
mov dword ptr [esp + 034h], eax
lea eax, [edx + edx*4]
lea eax, [edi + eax*2]
movsx edi, word ptr [eax]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 01Ch], edi
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 030h]
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fsqrt
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jne near ptr loc_6f7d29
push 0
push esi
push edx
xor eax, eax
mov al, byte ptr ds:[unk_c38004]
push 0
lea edx, [esp + 028h]
push edx
push ecx
mov dword ptr [esp + 044h], 0
mov edx, dword ptr [esp + 044h]
push eax
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [esp + 058h], 0
mov eax, dword ptr [esp + 058h]
mov dword ptr [esp + 05Ch], 0
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
call near ptr _ZN6CTrain18CreateMissionTrainE7CVectorbjPPS_S2_iib
mov eax, dword ptr ds:[unk_c37ffc]
add esp, 028h
test eax, eax
jne near ptr loc_6f7ccb
call near ptr _rand
cdq
mov ecx, 01Eh
idiv ecx
mov eax, dword ptr ds:[unk_c38008]
mov ebx, edx
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[unk_c37ffc]
mov ecx, dword ptr [eax*4 + pTrackNodes]
lea eax, [ecx + edx*2]
movsx edx, word ptr [eax]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 01Ch], edx
add ebx, 0Fh
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], ebx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fsub dword ptr ds:[unk_8724f8]
fstp dword ptr [esp + 02Ch]
fsub dword ptr ds:[unk_8724f4]
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fsqrt
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 5
jp short loc_6f7ce0
mov eax, ebx
cdq
sub eax, edx
sar eax, 1
mov ebx, eax
jmp short loc_6f7cdc
loc_6f7ccb:
call near ptr _rand
cdq
mov ecx, 7
idiv ecx
mov ebx, edx
add ebx, ecx
loc_6f7cdc:
mov dword ptr [esp + 014h], ebx
loc_6f7ce0:
mov esi, dword ptr [esp + 018h]
lea edx, [esp + 01Ch]
push edx
mov ecx, esi
call near ptr sub_6f5ba0
fild dword ptr [esp + 014h]
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_6f7d05
fstp dword ptr [esp + 01Ch]
jmp short loc_6f7d0f
loc_6f7d05:
mov eax, dword ptr [esp + 01Ch]
fstp st(0)
mov dword ptr [esp + 01Ch], eax
loc_6f7d0f:
mov ecx, dword ptr [esp + 01Ch]
push ecx
push esi
call near ptr _ZN6CTrain13SetTrainSpeedEPS_f
mov byte ptr [esi + 03D0h], bl
mov ecx, dword ptr ds:[unk_c38000]
add esp, 8
loc_6f7d29:
shl ecx, 6
add ecx, offset _trainCarriageModels
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_6f7d5b
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6f7d40:
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov edx, dword ptr [esi]
push edx
call near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
mov eax, dword ptr [esi + 4]
add esi, 4
add esp, 8
test eax, eax
jne short loc_6f7d40
loc_6f7d5b:
mov dword ptr ds:[unk_c3800c], 0
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
loc_6f7d6d:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_6f8160
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6f7d87
add eax, 030h
jmp short loc_6f7d8c
loc_6f7d87:
mov eax, offset unk_b6f02c
loc_6f7d8c:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
xor eax, eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
mov dword ptr ds:[unk_c37ffc], eax
lea esi, [eax*4]
call near ptr _rand
cdq
idiv dword ptr [esi + _tracksDatLineCount_iNumberOfTrackNodes]
mov dword ptr ds:[unk_c38008], edx
lea ecx, [edx + edx*4]
mov edx, dword ptr [esi + pTrackNodes]
lea eax, [edx + ecx*2]
movsx ecx, word ptr [eax]
movsx edx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 02Ch]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 024h]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fst dword ptr [esp + 014h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_6f7fcd
lea ecx, [esp + 038h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esp + 03Ch]
fadd dword ptr ds:[unk_858b44]
add esp, 8
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
je short loc_6f7ebb
lea edx, [esp + 044h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
push ecx
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr sub_72d9f0
add esp, 0Ch
test eax, 0880h
jne short loc_6f7ebb
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
call near ptr sub_72d9f0
add esp, 0Ch
test ah, 8
jne near ptr loc_6f7fcd
loc_6f7ebb:
call near ptr _rand
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f98]
mov ecx, eax
and cl, 1
mov byte ptr ds:[unk_c38004], cl
fnstsw ax
test ah, 5
jp near ptr loc_6f7f7d
mov esi, dword ptr ds:[unk_c37ffc]
mov ebx, dword ptr [esi*4 + pTrackNodes]
mov edx, dword ptr ds:[unk_c38008]
loc_6f7ef3:
test cl, cl
mov edi, edx
je short loc_6f7f0b
dec edx
mov dword ptr ds:[unk_c38008], edx
jns short loc_6f7f1c
add edx, dword ptr [esi*4 + _tracksDatLineCount_iNumberOfTrackNodes]
jmp short loc_6f7f16
loc_6f7f0b:
lea eax, [edx + 1]
cdq
idiv dword ptr [esi*4 + _tracksDatLineCount_iNumberOfTrackNodes]
loc_6f7f16:
mov dword ptr ds:[unk_c38008], edx
loc_6f7f1c:
lea eax, [edx + edx*4]
movsx ebp, word ptr [ebx + eax*2]
lea eax, [ebx + eax*2]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 01Ch], ebp
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 02Ch]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f98]
fnstsw ax
test ah, 5
jnp near ptr loc_6f7ef3
jmp short loc_6f7f81
loc_6f7f7d:
mov edi, dword ptr [esp + 01Ch]
loc_6f7f81:
mov ecx, dword ptr ds:[unk_c38064]
lea eax, [ecx + 1]
and eax, 080000007h
mov dword ptr ds:[unk_c3800c], 1
jns short loc_6f7fa0
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_6f7fa0:
fld dword ptr [esp + 014h]
mov dword ptr ds:[unk_c38064], eax
fcomp dword ptr ds:[unk_863994]
mov dword ptr ds:[unk_c38000], eax
fnstsw ax
test ah, 041h
jne near ptr loc_6f8160
mov dword ptr ds:[unk_c38008], edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
loc_6f7fcd:
mov eax, dword ptr ds:[unk_c3800c]
test eax, eax
jne near ptr loc_6f8160
cmp word ptr ds:[_ZN8CWeather13WeatherRegionE], 2
jne near ptr loc_6f8160
mov eax, 1
mov dword ptr ds:[unk_c37ffc], eax
lea esi, [eax*4]
call near ptr _rand
cdq
idiv dword ptr [esi + _tracksDatLineCount_iNumberOfTrackNodes]
mov eax, dword ptr [esi + pTrackNodes]
mov dword ptr ds:[unk_c38008], edx
lea edx, [edx + edx*4]
movsx ecx, word ptr [eax + edx*2]
lea eax, [eax + edx*2]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 02Ch]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fst dword ptr [esp + 014h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_6f8160
call near ptr _rand
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f98]
mov ebx, eax
and bl, 1
mov byte ptr ds:[unk_c38004], bl
fnstsw ax
test ah, 5
jp near ptr loc_6f812c
mov ecx, dword ptr ds:[unk_c37ffc]
mov esi, dword ptr [ecx*4 + pTrackNodes]
mov edx, dword ptr ds:[unk_c38008]
loc_6f80a6:
test bl, bl
je short loc_6f80bc
dec edx
mov dword ptr ds:[unk_c38008], edx
jns short loc_6f80cd
add edx, dword ptr [ecx*4 + _tracksDatLineCount_iNumberOfTrackNodes]
jmp short loc_6f80c7
loc_6f80bc:
lea eax, [edx + 1]
cdq
idiv dword ptr [ecx*4 + _tracksDatLineCount_iNumberOfTrackNodes]
loc_6f80c7:
mov dword ptr ds:[unk_c38008], edx
loc_6f80cd:
lea eax, [edx + edx*4]
movsx edi, word ptr [esi + eax*2]
lea eax, [esi + eax*2]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 01Ch], edi
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 02Ch]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f98]
fnstsw ax
test ah, 5
jnp near ptr loc_6f80a6
loc_6f812c:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_863994]
fnstsw ax
test ah, 5
jp short loc_6f8160
mov dword ptr ds:[unk_c3800c], 1
call near ptr _rand
and eax, 080000001h
jns short loc_6f8158
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_6f8158:
add eax, 8
mov dword ptr ds:[unk_c38000], eax
loc_6f8160:
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
