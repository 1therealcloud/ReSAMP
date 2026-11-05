.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern _ZN9CMessages20InsertStringInStringEPtS0_:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA:near
extern bBriefHistoryAllowedToUpdate:byte
extern fVehicleLODDistance:byte
extern gGxtString:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_8652c8:byte
extern unk_8652e8:byte
extern unk_865308:byte
extern unk_865378:byte
extern unk_86537c:byte
extern unk_865380:byte
extern unk_865384:byte
extern unk_865388:byte
extern unk_86538c:byte
extern unk_865390:byte
extern unk_ba8278:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c1a584:byte
extern unk_c1a590:byte
public _ZN12CMenuManager10PrintBriefEv
public loc_576392
public loc_5763a2
public loc_5763ba
public loc_5763ca
public loc_5763ef
public loc_5763ff
public loc_576440
public loc_57649e
public loc_5764b2
public loc_5764c8
public loc_5764d8
public loc_5764fd
public loc_576510
public loc_576550
public loc_576594
public loc_5765a4
public loc_5765ba
public loc_5765ca
public loc_5765dc
public loc_5765ec
public loc_5765fd
public loc_57660d
public loc_57661f
public loc_57662f
public loc_576640
public loc_576650
public loc_576662
public loc_576672
public loc_576683
public loc_576693
public loc_5766e1
public loc_576703
public loc_576713
public loc_576729
public loc_576739
public loc_57674b
public loc_57675b
public loc_57676c
public loc_57677c
public loc_57678e
public loc_57679e
public loc_5767af
public loc_5767bf
public loc_5767d1
public loc_5767e1
public loc_5767f2
public loc_576802
public loc_576850
.text segment byte public use32 'CODE'
_ZN12CMenuManager10PrintBriefEv:
sub esp, 024h
push ebx
push esi
push 0FFh
push 0E1h
push 0E1h
mov ebx, ecx
push 0E1h
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 0Ch
cmp eax, 01C0h
jne short loc_576392
mov dword ptr [esp + 8], 03F333333h
jmp short loc_5763a2
loc_576392:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp + 8]
loc_5763a2:
mov eax, dword ptr ds:[unk_c17044]
mov esi, 0280h
cmp eax, esi
jne short loc_5763ba
mov dword ptr [esp + 0Ch], 03EFAE147h
jmp short loc_5763ca
loc_5763ba:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865390]
fstp dword ptr [esp + 0Ch]
loc_5763ca:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr _ZN5CFont12SetScaleLangEf
mov eax, dword ptr ds:[unk_c17044]
add esp, 8
cmp eax, esi
jne short loc_5763ef
mov dword ptr [esp + 0Ch], 0440C0000h
jmp short loc_5763ff
loc_5763ef:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_86538c]
fstp dword ptr [esp + 0Ch]
loc_5763ff:
mov ecx, dword ptr [esp + 0Ch]
push edi
push ecx
call near ptr _ZN5CFont8SetWrapxEf
push 1
call near ptr _ZN5CFont21SetDropShadowPositionEa
push 0
call near ptr _ZN5CFont10SetJustifyEh
movzx edi, byte ptr [ebx + 8]
lea edx, [edi - 3]
add esp, 0Ch
cmp edi, edx
mov dword ptr [esp + 0Ch], 042C80000h
jl near ptr loc_576510
mov esi, edi
shl esi, 5
add esi, offset unk_c1a584
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_576440:
mov eax, dword ptr [esi - 014h]
test eax, eax
je near ptr loc_5764fd
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
push offset gGxtString
push ecx
mov ecx, dword ptr [esi - 4]
push edx
mov edx, dword ptr [esi - 8]
push ecx
mov ecx, dword ptr [esi - 0Ch]
push edx
mov edx, dword ptr [esi - 010h]
push ecx
push edx
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
mov eax, dword ptr [esi + 8]
push eax
push offset gGxtString
call near ptr _ZN9CMessages20InsertStringInStringEPtS0_
push offset gGxtString
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
mov eax, dword ptr ds:[unk_c17048]
add esp, 02Ch
cmp eax, 01C0h
jne short loc_57649e
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], ecx
jmp short loc_5764b2
loc_57649e:
fild dword ptr ds:[unk_c17048]
fmul dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 010h]
loc_5764b2:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_5764c8
mov dword ptr [esp + 014h], 0428C0000h
jmp short loc_5764d8
loc_5764c8:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865388]
fstp dword ptr [esp + 014h]
loc_5764d8:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push offset gGxtString
push edx
push eax
call near ptr _ZN5CFont11PrintStringEffPc
fld dword ptr [esp + 018h]
fadd dword ptr ds:[fVehicleLODDistance]
add esp, 0Ch
fstp dword ptr [esp + 0Ch]
loc_5764fd:
movzx ecx, byte ptr [ebx + 8]
dec edi
sub ecx, 3
sub esi, 020h
cmp edi, ecx
jge near ptr loc_576440
loc_576510:
push 0
call near ptr _ZN5CFont10SetJustifyEh
mov al, byte ptr [ebx + 078h]
add esp, 4
test al, al
pop edi
je near ptr loc_576850
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov esi, dword ptr ds:[unk_ba8278]
mov edx, eax
sub edx, esi
cmp edx, 02BCh
jbe short loc_576550
mov dword ptr ds:[unk_ba8278], eax
mov al, byte ptr ds:[bBriefHistoryAllowedToUpdate]
test al, al
sete byte ptr ds:[bBriefHistoryAllowedToUpdate]
loc_576550:
mov al, byte ptr ds:[bBriefHistoryAllowedToUpdate]
test al, al
je near ptr loc_576850
mov al, byte ptr [ebx + 8]
cmp al, 013h
jae near ptr loc_5766e1
movzx eax, al
shl eax, 5
mov ecx, dword ptr [eax + unk_c1a590]
test ecx, ecx
je near ptr loc_5766e1
mov ecx, dword ptr ds:[unk_c17048]
cmp ecx, 01C0h
jne short loc_576594
mov dword ptr [esp + 010h], 042C80000h
jmp short loc_5765a4
loc_576594:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865308]
fstp dword ptr [esp + 010h]
loc_5765a4:
mov eax, dword ptr ds:[unk_c17044]
cmp eax, 0280h
jne short loc_5765ba
mov dword ptr [esp + 0Ch], 042480000h
jmp short loc_5765ca
loc_5765ba:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652c8]
fstp dword ptr [esp + 0Ch]
loc_5765ca:
cmp ecx, 01C0h
jne short loc_5765dc
mov dword ptr [esp + 8], 042DC0000h
jmp short loc_5765ec
loc_5765dc:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652e8]
fstp dword ptr [esp + 8]
loc_5765ec:
cmp eax, 0280h
jne short loc_5765fd
mov dword ptr [esp + 014h], 042340000h
jmp short loc_57660d
loc_5765fd:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865384]
fstp dword ptr [esp + 014h]
loc_57660d:
cmp ecx, 01C0h
jne short loc_57661f
mov dword ptr [esp + 018h], 042DC0000h
jmp short loc_57662f
loc_57661f:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652e8]
fstp dword ptr [esp + 018h]
loc_57662f:
cmp eax, 0280h
jne short loc_576640
mov dword ptr [esp + 01Ch], 0425C0000h
jmp short loc_576650
loc_576640:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865380]
fstp dword ptr [esp + 01Ch]
loc_576650:
cmp ecx, 01C0h
jne short loc_576662
mov dword ptr [esp + 020h], 042C80000h
jmp short loc_576672
loc_576662:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865308]
fstp dword ptr [esp + 020h]
loc_576672:
cmp eax, 0280h
jne short loc_576683
mov dword ptr [esp + 024h], 042480000h
jmp short loc_576693
loc_576683:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652c8]
fstp dword ptr [esp + 024h]
loc_576693:
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 038h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esp + 03Ch]
push eax
push ecx
push edx
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
loc_5766e1:
cmp byte ptr [ebx + 8], 3
jbe near ptr loc_576850
mov ecx, dword ptr ds:[unk_c17048]
cmp ecx, 01C0h
jne short loc_576703
mov dword ptr [esp + 024h], 043AE0000h
jmp short loc_576713
loc_576703:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_86537c]
fstp dword ptr [esp + 024h]
loc_576713:
mov eax, dword ptr ds:[unk_c17044]
cmp eax, 0280h
jne short loc_576729
mov dword ptr [esp + 020h], 042480000h
jmp short loc_576739
loc_576729:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652c8]
fstp dword ptr [esp + 020h]
loc_576739:
cmp ecx, 01C0h
jne short loc_57674b
mov dword ptr [esp + 01Ch], 043A90000h
jmp short loc_57675b
loc_57674b:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865378]
fstp dword ptr [esp + 01Ch]
loc_57675b:
cmp eax, 0280h
jne short loc_57676c
mov dword ptr [esp + 018h], 042340000h
jmp short loc_57677c
loc_57676c:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865384]
fstp dword ptr [esp + 018h]
loc_57677c:
cmp ecx, 01C0h
jne short loc_57678e
mov dword ptr [esp + 014h], 043A90000h
jmp short loc_57679e
loc_57678e:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865378]
fstp dword ptr [esp + 014h]
loc_57679e:
cmp eax, 0280h
jne short loc_5767af
mov dword ptr [esp + 010h], 0425C0000h
jmp short loc_5767bf
loc_5767af:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865380]
fstp dword ptr [esp + 010h]
loc_5767bf:
cmp ecx, 01C0h
jne short loc_5767d1
mov dword ptr [esp + 0Ch], 043AE0000h
jmp short loc_5767e1
loc_5767d1:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_86537c]
fstp dword ptr [esp + 0Ch]
loc_5767e1:
cmp eax, 0280h
jne short loc_5767f2
mov dword ptr [esp + 8], 042480000h
jmp short loc_576802
loc_5767f2:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652c8]
fstp dword ptr [esp + 8]
loc_576802:
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 038h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ecx
call near ptr _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
add esp, 024h
loc_576850:
pop esi
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
