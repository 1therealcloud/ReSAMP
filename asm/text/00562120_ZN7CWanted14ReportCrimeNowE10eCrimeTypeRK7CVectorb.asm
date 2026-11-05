.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity13AddAudioEventEi10eCrimeTypeRK7CVector:near
extern _ZN7CDarkel6StatusE:byte
extern _ZN7CWanted17UpdateWantedLevelEv:near
extern _ZN9CGangWars22GangWarFightingGoingOnEv:near
extern __ftol2:near
extern fVehicleLODDistance:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858a14:byte
extern unk_858b48:byte
extern unk_858c24:byte
extern unk_858c80:byte
extern unk_858ca4:byte
extern unk_858cb4:byte
extern unk_858fe8:byte
extern unk_859008:byte
extern unk_85a700:byte
extern unk_85f070:byte
extern unk_864e30:byte
extern unk_969171:byte
public _ZN7CWanted14ReportCrimeNowE10eCrimeTypeRK7CVectorb
public loc_562148
public loc_562163
public loc_562167
public loc_562178
public loc_56218e
public loc_56219f
public loc_5621b7
public loc_5621c6
public loc_5621d5
public loc_5621e1
public loc_5621ed
public loc_5621f9
public loc_562205
public loc_562211
public loc_56221d
public loc_562229
public loc_562235
public loc_562241
public loc_56224d
public loc_562259
public loc_56225f
public loc_562268
public loc_562273
public loc_562297
public loc_562298
public loc_5622a0
.text segment byte public use32 'CODE'
_ZN7CWanted14ReportCrimeNowE10eCrimeTypeRK7CVectorb:
push ecx
mov al, byte ptr ds:[unk_969171]
test al, al
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 02Ch]
db 0Fh,085h,063h,01h,00h,00h ; jne 0x562298
cmp word ptr ds:[_ZN7CDarkel6StatusE], 1
fld dword ptr [esi + 014h]
jne short loc_562148
fmul dword ptr ds:[unk_858c24]
loc_562148:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_562163
fstp st(0)
mov dword ptr [esp + 8], 0
jmp short loc_562167
loc_562163:
fstp dword ptr [esp + 8]
loc_562167:
call near ptr _ZN9CGangWars22GangWarFightingGoingOnEv
test al, al
je short loc_562178
mov dword ptr [esp + 8], 0
loc_562178:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_56218e
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_864e30]
fstp dword ptr [esp + 8]
loc_56218e:
call near ptr _ZN9CGangWars22GangWarFightingGoingOnEv
test al, al
je short loc_56219f
mov dword ptr [esp + 8], 0
loc_56219f:
push ebx
mov ebx, dword ptr [esp + 014h]
lea eax, [ebx - 2]
cmp eax, 014h
db 0Fh,087h,0B8h,00h,00h,00h ; ja 0x562268
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5622a0]
dd offset loc_5622a0
loc_5621b7:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c80]
jmp near ptr loc_56225f
loc_5621c6:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858cb4]
jmp near ptr loc_56225f
loc_5621d5:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_85f070]
jmp short loc_56225f
loc_5621e1:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858628]
jmp short loc_56225f
loc_5621ed:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858ca4]
jmp short loc_56225f
loc_5621f9:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b48]
jmp short loc_56225f
loc_562205:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_85862c]
jmp short loc_56225f
loc_562211:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859008]
jmp short loc_56225f
loc_56221d:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_85a700]
jmp short loc_56225f
loc_562229:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[fVehicleLODDistance]
jmp short loc_56225f
loc_562235:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858a14]
jmp short loc_56225f
loc_562241:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[g_blendDist_]
jmp short loc_56225f
loc_56224d:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858fe8]
jmp short loc_56225f
loc_562259:
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
loc_56225f:
fiadd dword ptr [esi]
call near ptr __ftol2
mov dword ptr [esi], eax
loc_562268:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
cmp eax, ecx
jg short loc_562273
mov eax, ecx
loc_562273:
mov ecx, esi
mov dword ptr [esi], eax
call near ptr _ZN7CWanted17UpdateWantedLevelEv
cmp dword ptr [esi + 02Ch], edi
jle short loc_562297
mov eax, dword ptr [esp + 018h]
push eax
push ebx
push 0A4h
lea ecx, [esi + 021Ch]
call near ptr _ZN27CAEPoliceScannerAudioEntity13AddAudioEventEi10eCrimeTypeRK7CVector
loc_562297:
pop ebx
loc_562298:
pop edi
pop esi
pop ecx
ret 0Ch
mov edi, edi
loc_5622a0:
dd offset loc_5621b7
dd offset loc_5621c6
dd offset loc_5621ed
dd offset loc_562235
dd offset loc_5621f9
dd offset loc_562205
dd offset loc_5621b7
dd offset loc_5621b7
dd offset loc_562211
dd offset loc_562235
dd offset loc_56221d
dd offset loc_562241
dd offset loc_562235
dd offset loc_562241
dd offset loc_56221d
dd offset loc_56224d
dd offset loc_5621d5
dd offset loc_5621e1
dd offset loc_562229
dd offset loc_562259
dd offset loc_562259
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
