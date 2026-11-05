.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN12CMenuManager8StretchXEf:near
extern _ZN12CMenuManager8StretchYEf:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont21PrintStringFromBottomEffPt:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern aFea_scf:byte
extern aFea_scs:byte
extern aFeh_bpo:byte
extern aFeh_jmp:byte
extern aFeh_snc:byte
extern aFeh_ssa:byte
extern aFet_app:byte
extern aFet_hrd:byte
extern aFet_mig:byte
extern aFet_rso:byte
extern aFet_sts:byte
extern unk_8ce012:byte
extern unk_ba82a0:byte
extern unk_c17048:byte
public _ZN12CMenuManager17DisplayHelperTextEPc
public loc_57e259
public loc_57e25e
public loc_57e2da
public loc_57e309
public loc_57e326
public loc_57e339
public loc_57e370
public loc_57e375
public loc_57e37f
public loc_57e380
public loc_57e385
public loc_57e3bb
public loc_57e3c2
public loc_57e3c9
public loc_57e3d0
public loc_57e3d7
public loc_57e3de
public loc_57e411
public loc_57e41b
public loc_57e425
public loc_57e42f
public loc_57e439
public loc_57e449
public loc_57e44e
public loc_57e46c
public loc_57e484
public loc_57e498
.text segment byte public use32 'CODE'
_ZN12CMenuManager17DisplayHelperTextEPc:
push esi
mov esi, ecx
cmp byte ptr [esi + 015Dh], 5
push edi
mov edi, 0FFh
je short loc_57e259
push 03F19999Ah
jmp short loc_57e25e
loc_57e259:
push 03F000000h
loc_57e25e:
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
mov ecx, esi
push 03ECCCCCDh
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
add esp, 8
push 2
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont7SetEdgeEa
mov eax, dword ptr [esp + 018h]
add esp, 0Ch
test eax, eax
je short loc_57e2da
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 01Ch]
mov edi, eax
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push edi
db 0E9h,0A6h,00h,00h,00h ; jmp 0x57e380
loc_57e2da:
mov eax, dword ptr [esi + 01B18h]
test eax, eax
je short loc_57e339
cmp eax, 1
je short loc_57e339
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov edi, dword ptr ds:[unk_ba82a0]
mov ecx, eax
sub ecx, edi
cmp ecx, 0Ah
jbe short loc_57e309
mov dword ptr ds:[unk_ba82a0], eax
add dword ptr [esi + 01AECh], -2
loc_57e309:
cmp dword ptr [esi + 01AECh], 1
jge short loc_57e326
mov dword ptr [esi + 01B18h], 0
mov dword ptr [esi + 01AECh], 012Ch
loc_57e326:
mov edi, dword ptr [esi + 01AECh]
cmp edi, 0FFh
jle short loc_57e339
mov edi, 0FFh
loc_57e339:
push edi
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
mov eax, dword ptr [esi + 01B18h]
add esp, 4
dec eax
cmp eax, 5
db 077h,075h ; ja 0x57e3de
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57e46c]
dd offset loc_57e46c
loc_57e370:
push offset aFea_scs
loc_57e375:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
loc_57e37f:
push eax
loc_57e380:
push 041200000h
loc_57e385:
fild dword ptr ds:[unk_c17048]
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
fsubr dword ptr [esp + 010h]
push ecx
mov ecx, esi
fstp dword ptr [esp]
push 044188000h
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont21PrintStringFromBottomEffPt
add esp, 0Ch
pop edi
pop esi
ret 4
loc_57e3bb:
push offset aFea_scf
jmp short loc_57e375
loc_57e3c2:
push offset aFet_hrd
jmp short loc_57e375
loc_57e3c9:
push offset aFet_rso
jmp short loc_57e375
loc_57e3d0:
push offset aFet_sts
jmp short loc_57e375
loc_57e3d7:
push offset aFet_app
jmp short loc_57e375
loc_57e3de:
mov cl, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
movsx edx, cl
imul edx, edx, 0E2h
lea eax, [eax + eax*8]
movzx eax, byte ptr [edx + eax*2 + unk_8ce012]
add eax, -2
cmp eax, 036h
db 077h,036h ; ja 0x57e439
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x57e498]
dd offset loc_57e498
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x57e484]
dd offset loc_57e484
loc_57e411:
push offset aFeh_snc
db 0E9h,05Ah,0FFh,0FFh,0FFh ; jmp 0x57e375
loc_57e41b:
push offset aFeh_jmp
db 0E9h,050h,0FFh,0FFh,0FFh ; jmp 0x57e375
loc_57e425:
push offset aFeh_bpo
db 0E9h,046h,0FFh,0FFh,0FFh ; jmp 0x57e375
loc_57e42f:
push offset aFet_mig
db 0E9h,03Ch,0FFh,0FFh,0FFh ; jmp 0x57e375
loc_57e439:
test cl, cl
mov ecx, offset TheText
jne short loc_57e449
push offset aFeh_ssa
jmp short loc_57e44e
loc_57e449:
push offset aFet_mig
loc_57e44e:
call near ptr _ZN5CText3GetEPKc
cmp byte ptr [esi + 015Dh], 5
db 0Fh,085h,01Fh,0FFh,0FFh,0FFh ; jne 0x57e37f
push eax
push 040000000h
db 0E9h,01Ah,0FFh,0FFh,0FFh ; jmp 0x57e385
nop
loc_57e46c:
dd offset loc_57e3d7
dd offset loc_57e3c2
dd offset loc_57e3c9
dd offset loc_57e3bb
dd offset loc_57e370
dd offset loc_57e3d0
loc_57e484:
dd offset loc_57e425
dd offset loc_57e41b
dd offset loc_57e411
dd offset loc_57e42f
dd offset loc_57e439
loc_57e498:
db 00h,04h,04h,01h,02h,01h,01h,01h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,03h,090h
.text ends
end
