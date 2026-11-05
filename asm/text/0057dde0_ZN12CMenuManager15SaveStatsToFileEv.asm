.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _Z13GxtCharStrcpyPcPKc:near
extern _Z14GxtCharToAsciiPch:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats17ConstructStatLineEih:near
extern _ZN6CStats21LastMissionPassedNameE:byte
extern _ZN6CStats21m_ThisStatIsABarChartE:byte
extern _ZN6CStats24FindCriminalRatingNumberEv:near
extern _ZN6CStats24FindCriminalRatingStringEv:near
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern __strdate:near
extern _fclose:near
extern _fopen:near
extern _fprintf:near
extern _strupr:near
extern a0_0f:byte
extern aBodyBgcolor000:byte
extern aColorFfffff:byte
extern aCrimra:byte
extern aFeh_sta:byte
extern aFes_ach:byte
extern aFes_cmi:byte
extern aFes_cri:byte
extern aFes_dat:byte
extern aFes_gan:byte
extern aFes_mis:byte
extern aFes_mon:byte
extern aFes_msc:byte
extern aFes_pla:byte
extern aFes_wea:byte
extern aFontStrongDi_0:byte
extern aFontStrongDivT:byte
extern aHelveticaSansS:byte
extern aItbeg:byte
extern aS:byte
extern aSDFontTdTrTrAl:byte
extern aSFontBrSStrong:byte
extern aSFontStrongBrF:byte
extern aSStrongBrStron:byte
extern aSize5FaceArial:byte
extern aStats_html:byte
extern aStrongFontColo:byte
extern aStrongFontTdTd:byte
extern aStrongFontTd_0:byte
extern aTableBody:byte
extern aTableBrTableWi:byte
extern aTableWidth560A:byte
extern aTdFontColorF00:byte
extern aTdFontColorF_0:byte
extern aTdFontColorF_1:byte
extern aTdHeight10Cols:byte
extern aTdHeight20Cols:byte
extern aTdHeight40Cols:byte
extern aTdHeight59Cols:byte
extern aTitleGrandThef:byte
extern aTrAlignCente_0:byte
extern aTrAlignCente_1:byte
extern aTrAlignCente_2:byte
extern aTrAlignCenterV:byte
extern aTrAlignLeftV_0:byte
extern aTrAlignLeftVal:byte
extern aW:byte
extern atoi:near
extern gGxtString:byte
extern gGxtString2:byte
extern gta_empty_string:byte
extern sprintf:near
extern unk_858628:byte
extern unk_858cdc:byte
extern unk_865a24:byte
public _ZN12CMenuManager15SaveStatsToFileEv
public loc_57de1a
public loc_57de1f
public loc_57dfd0
public loc_57e006
public loc_57e00f
public loc_57e018
public loc_57e021
public loc_57e02a
public loc_57e033
public loc_57e03c
public loc_57e045
public loc_57e04c
public loc_57e06b
public loc_57e083
public loc_57e0b3
public loc_57e0d8
public loc_57e0e6
public loc_57e13e
public loc_57e152
public loc_57e160
public loc_57e168
public loc_57e170
public loc_57e18c
public loc_57e1f2
public loc_57e21c
.text segment byte public use32 'CODE'
_ZN12CMenuManager15SaveStatsToFileEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 020h
push ebx
push ebp
push esi
mov ebx, ecx
push edi
mov dword ptr [esp + 020h], ebx
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
lea eax, [esp + 024h]
push eax
call near ptr __strdate
mov al, byte ptr ds:[_ZN6CStats21LastMissionPassedNameE]
add esp, 4
test al, al
mov ecx, offset TheText
je short loc_57de1a
push offset _ZN6CStats21LastMissionPassedNameE
jmp short loc_57de1f
loc_57de1a:
push offset aItbeg
loc_57de1f:
call near ptr _ZN5CText3GetEPKc
push offset aW
push offset aStats_html
mov edi, eax
call near ptr _fopen
mov esi, eax
add esp, 8
test esi, esi
db 0Fh,084h,0B0h,03h,00h,00h ; je 0x57e1f2
push offset aTitleGrandThef
push esi
call near ptr _fprintf
push offset aBodyBgcolor000
push esi
call near ptr _fprintf
push offset aTableWidth560A
push esi
call near ptr _fprintf
push offset aTrAlignCenterV
push esi
call near ptr _fprintf
push offset aTdHeight59Cols
push esi
call near ptr _fprintf
push offset aHelveticaSansS
push esi
call near ptr _fprintf
push offset aSize5FaceArial
push esi
call near ptr _fprintf
push offset aStrongFontColo
push esi
call near ptr _fprintf
add esp, 040h
push 0
push offset aFeh_sta
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
push eax
call near ptr _strupr
push eax
push offset aSFontStrongBrF
push esi
call near ptr _fprintf
push offset aColorFfffff
push esi
call near ptr _fprintf
push offset aTrAlignCente_0
push esi
call near ptr _fprintf
push offset aTrAlignCente_1
push esi
call near ptr _fprintf
add esp, 030h
push 0
push offset aFes_dat
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
push eax
push offset aTdHeight40Cols
push esi
call near ptr _fprintf
add esp, 014h
push 0
push offset aFes_cmi
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
push eax
lea ecx, [esp + 030h]
push ecx
push offset aSFontBrSStrong
push esi
call near ptr _fprintf
push 0
push edi
call near ptr _Z14GxtCharToAsciiPch
push eax
call near ptr _strupr
push eax
push offset aSStrongBrStron
push esi
call near ptr _fprintf
push offset aTrAlignCente_2
push esi
call near ptr _fprintf
push offset aTdHeight10Cols
push esi
call near ptr _fprintf
add esp, 040h
push 0
push offset aCrimra
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
push eax
push offset aTdHeight20Cols
push esi
call near ptr _fprintf
call near ptr _ZN6CStats24FindCriminalRatingStringEv
push eax
push offset gGxtString
call near ptr _Z13GxtCharStrcpyPcPKc
push 0
push offset gGxtString
call near ptr _Z14GxtCharToAsciiPch
mov edi, eax
call near ptr _ZN6CStats24FindCriminalRatingNumberEv
push eax
push edi
push offset aSDFontTdTrTrAl
push esi
call near ptr _fprintf
add esp, 034h
xor edi, edi
mov byte ptr [esp + 014h], 0
mov dword ptr [esp + 018h], edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_57dfd0:
mov edx, dword ptr [esp + 014h]
push edx
push 01869Fh
call near ptr _ZN6CStats17ConstructStatLineEih
push offset aFontStrongDivT
push esi
mov ebx, eax
call near ptr _fprintf
push offset aTrAlignLeftVal
push esi
call near ptr _fprintf
add esp, 018h
cmp edi, 7
db 077h,06Ch ; ja 0x57e06b
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x57e21c]
dd offset loc_57e21c
loc_57e006:
push 0
push offset aFes_pla
jmp short loc_57e04c
loc_57e00f:
push 0
push offset aFes_mon
jmp short loc_57e04c
loc_57e018:
push 0
push offset aFes_wea
jmp short loc_57e04c
loc_57e021:
push 0
push offset aFes_gan
jmp short loc_57e04c
loc_57e02a:
push 0
push offset aFes_cri
jmp short loc_57e04c
loc_57e033:
push 0
push offset aFes_ach
jmp short loc_57e04c
loc_57e03c:
push 0
push offset aFes_mis
jmp short loc_57e04c
loc_57e045:
push 0
push offset aFes_msc
loc_57e04c:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
push eax
push offset aS
push esi
call near ptr _fprintf
add esp, 014h
loc_57e06b:
push offset aStrongFontTdTd
push esi
call near ptr _fprintf
add esp, 8
xor ebp, ebp
test ebx, ebx
jle near ptr loc_57e18c
loc_57e083:
mov eax, dword ptr [esp + 014h]
push eax
push ebp
call near ptr _ZN6CStats17ConstructStatLineEih
push 0
push offset gGxtString
call near ptr _Z14GxtCharToAsciiPch
mov edi, eax
mov al, byte ptr [edi]
add esp, 010h
test al, al
je short loc_57e0b3
push offset aFontStrongDi_0
push esi
call near ptr _fprintf
add esp, 8
loc_57e0b3:
push offset aTrAlignLeftV_0
push esi
call near ptr _fprintf
mov al, byte ptr [edi]
add esp, 8
test al, al
je short loc_57e0d8
push edi
push offset aS
push esi
call near ptr _fprintf
add esp, 0Ch
jmp short loc_57e0e6
loc_57e0d8:
push offset unk_865a24
push esi
call near ptr _fprintf
add esp, 8
loc_57e0e6:
push offset aStrongFontTd_0
push esi
call near ptr _fprintf
push 0
push offset gGxtString2
call near ptr _Z14GxtCharToAsciiPch
add esp, 010h
cmp word ptr ds:[_ZN6CStats21m_ThisStatIsABarChartE], 0
mov edi, eax
je short loc_57e152
push edi
call near ptr atoi
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
add esp, 4
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858628]
fcom dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jnp short loc_57e13e
fstp st(0)
fld dword ptr ds:[unk_858628]
loc_57e13e:
sub esp, 8
fstp qword ptr [esp]
push offset a0_0f
push edi
call near ptr sprintf
add esp, 010h
loc_57e152:
cmp byte ptr [edi], 0
je short loc_57e170
mov eax, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_57e160:
cmp byte ptr [eax], 07Ch
jne short loc_57e168
mov byte ptr [eax], 0BAh
loc_57e168:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_57e160
loc_57e170:
push edi
push offset aS
push esi
call near ptr _fprintf
add esp, 0Ch
inc ebp
cmp ebp, ebx
jl near ptr loc_57e083
mov edi, dword ptr [esp + 018h]
loc_57e18c:
mov al, byte ptr [esp + 014h]
inc al
inc edi
cmp al, 8
mov byte ptr [esp + 014h], al
mov dword ptr [esp + 018h], edi
db 0Fh,082h,02Dh,0FEh,0FFh,0FFh ; jb 0x57dfd0
push offset aFontStrongDi_0
push esi
call near ptr _fprintf
push offset aTableBrTableWi
push esi
call near ptr _fprintf
push offset aTdFontColorF00
push esi
call near ptr _fprintf
push offset aTdFontColorF_0
push esi
call near ptr _fprintf
push offset aTdFontColorF_1
push esi
call near ptr _fprintf
push offset aTableBody
push esi
call near ptr _fprintf
push esi
call near ptr _fclose
mov ebx, dword ptr [esp + 054h]
add esp, 034h
loc_57e1f2:
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
pop edi
mov dword ptr [ebx + 01B18h], 6
mov dword ptr [ebx + 01AECh], 012Ch
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
nop
loc_57e21c:
dd offset loc_57e006
dd offset loc_57e00f
dd offset loc_57e018
dd offset loc_57e021
dd offset loc_57e02a
dd offset loc_57e033
dd offset loc_57e03c
dd offset loc_57e045
nop
nop
nop
nop
.text ends
end
