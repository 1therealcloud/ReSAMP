.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern __ftol2:near
extern aDataSurfinfo_d:byte
extern aDefault_1:byte
extern aDust:byte
extern aHard:byte
extern aLoose:byte
extern aMuddy:byte
extern aNone:byte
extern aR:byte
extern aRoad:byte
extern aRubber:byte
extern aSSFFSSDDDDDDDD:byte
extern aSand:byte
extern aSandy:byte
extern aSparks:byte
extern aWet:byte
extern aWood:byte
extern sscanf:near
extern unk_858628:byte
extern unk_85862c:byte
public _ZN14SurfaceInfos_c16LoadSurfaceInfosEv
public loc_55ebc2
public loc_55ed20
public loc_55ed53
public loc_55ed86
public loc_55edb6
public loc_55ede6
public loc_55ee14
public loc_55ee16
public loc_55ee6b
public loc_55ee96
public loc_55eeb9
public loc_55eebf
public loc_55eee2
public loc_55ef0e
public loc_55ef35
public loc_55ef69
public loc_55ef92
public loc_55efbb
public loc_55efe2
public loc_55efe8
public loc_55f281
public loc_55f294
.text segment byte public use32 'CODE'
_ZN14SurfaceInfos_c16LoadSurfaceInfosEv:
sub esp, 0140h
push ebp
push esi
push offset aR
push offset aDataSurfinfo_d
mov ebp, ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push esi
mov dword ptr [esp + 07Ch], esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 0Ch
test eax, eax
je near ptr loc_55f294
push ebx
push edi
loc_55ebc2:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_55f281
test cl, cl
je near ptr loc_55f281
lea ecx, [esp + 0B0h]
push ecx
lea edx, [esp + 074h]
push edx
lea ecx, [esp + 070h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 064h]
push edx
lea ecx, [esp + 060h]
push ecx
lea edx, [esp + 05Ch]
push edx
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 054h]
push edx
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 04Ch]
push edx
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 044h]
push edx
lea ecx, [esp + 0B4h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0C4h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0BCh]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0D0h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0C4h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0E8h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0CCh]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0FCh]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0168h]
push ecx
lea edx, [esp + 014Ch]
push edx
lea ecx, [esp + 0DCh]
push ecx
lea edx, [esp + 098h]
push edx
lea ecx, [esp + 0118h]
push ecx
lea edx, [esp + 019Ch]
push edx
push offset aSSFFSSDDDDDDDD
push eax
call near ptr sscanf
add esp, 098h
lea eax, [esp + 0110h]
push eax
mov ecx, ebp
call near ptr _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc
mov ebx, eax
mov edi, offset aRubber
lea esi, [esp + 090h]
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_55ed20
lea eax, [ebx + ebx*2]
mov ecx, dword ptr [ebp + eax*4 + 094h]
lea eax, [ebp + eax*4 + 094h]
and ecx, 0FFFFFFF8h
jmp near ptr loc_55ee14
loc_55ed20:
mov edi, offset aHard
lea esi, [esp + 090h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55ed53
lea eax, [ebx + ebx*2]
mov ecx, dword ptr [ebp + eax*4 + 094h]
lea eax, [ebp + eax*4 + 094h]
and ecx, 0FFFFFFF9h
or ecx, 1
jmp near ptr loc_55ee14
loc_55ed53:
mov edi, offset aRoad
lea esi, [esp + 090h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55ed86
lea eax, [ebx + ebx*2]
mov ecx, dword ptr [ebp + eax*4 + 094h]
lea eax, [ebp + eax*4 + 094h]
and ecx, 0FFFFFFFAh
or ecx, 2
jmp near ptr loc_55ee14
loc_55ed86:
mov edi, offset aLoose
lea esi, [esp + 090h]
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_55edb6
lea eax, [ebx + ebx*2]
mov ecx, dword ptr [ebp + eax*4 + 094h]
lea eax, [ebp + eax*4 + 094h]
and ecx, 0FFFFFFFBh
or ecx, 3
jmp short loc_55ee14
loc_55edb6:
mov edi, offset aSand
lea esi, [esp + 090h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55ede6
lea eax, [ebx + ebx*2]
mov ecx, dword ptr [ebp + eax*4 + 094h]
lea eax, [ebp + eax*4 + 094h]
and ecx, 0FFFFFFFCh
or ecx, 4
jmp short loc_55ee14
loc_55ede6:
mov edi, offset aWet
lea esi, [esp + 090h]
mov ecx, 4
xor edx, edx
repe cmpsb
jne short loc_55ee16
lea eax, [ebx + ebx*2]
mov ecx, dword ptr [ebp + eax*4 + 094h]
lea eax, [ebp + eax*4 + 094h]
and ecx, 0FFFFFFFDh
or ecx, 5
loc_55ee14:
mov dword ptr [eax], ecx
loc_55ee16:
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
lea edx, [ebx + ebx*2 + 024h]
mov byte ptr [ebp + edx*4], al
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858628]
lea eax, [ebx + ebx*2]
lea ebx, [ebp + eax*4]
call near ptr __ftol2
mov edi, offset aDefault_1
lea esi, [esp + 0D0h]
mov ecx, 8
xor edx, edx
mov byte ptr [ebx + 091h], al
repe cmpsb
jne short loc_55ee6b
mov eax, dword ptr [ebx + 094h]
and eax, 0FFFFFFE7h
jmp short loc_55eeb9
loc_55ee6b:
mov edi, offset aSandy
lea esi, [esp + 0D0h]
mov ecx, 6
xor eax, eax
repe cmpsb
jne short loc_55ee96
mov ecx, dword ptr [ebx + 094h]
and ecx, 0FFFFFFF7h
or ecx, 010h
mov dword ptr [ebx + 094h], ecx
jmp short loc_55eebf
loc_55ee96:
mov edi, offset aMuddy
lea esi, [esp + 0D0h]
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_55eebf
mov eax, dword ptr [ebx + 094h]
and eax, 0FFFFFFEFh
or eax, 8
loc_55eeb9:
mov dword ptr [ebx + 094h], eax
loc_55eebf:
mov edi, offset aNone
lea esi, [esp + 0F0h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55eee2
and dword ptr [ebx + 094h], 0FFFFFF1Fh
jmp short loc_55ef0e
loc_55eee2:
mov edi, offset aSparks
lea esi, [esp + 0F0h]
mov ecx, 7
xor eax, eax
repe cmpsb
jne short loc_55ef0e
mov ecx, dword ptr [ebx + 094h]
and ecx, 0FFFFFF3Fh
or ecx, 020h
mov dword ptr [ebx + 094h], ecx
loc_55ef0e:
mov edi, offset aNone
lea esi, [esp + 0B0h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55ef35
mov eax, dword ptr [ebx + 094h]
and eax, 0FFFFF8FFh
jmp near ptr loc_55efe2
loc_55ef35:
mov edi, offset aSparks
lea esi, [esp + 0B0h]
mov ecx, 7
xor eax, eax
repe cmpsb
jne short loc_55ef69
mov ecx, dword ptr [ebx + 094h]
and ecx, 0FFFFF9FFh
or ecx, 0100h
mov dword ptr [ebx + 094h], ecx
jmp near ptr loc_55efe8
loc_55ef69:
mov edi, offset aSand
lea esi, [esp + 0B0h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55ef92
mov eax, dword ptr [ebx + 094h]
and eax, 0FFFFFAFFh
or eax, 0200h
jmp short loc_55efe2
loc_55ef92:
mov edi, offset aWood
lea esi, [esp + 0B0h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55efbb
mov eax, dword ptr [ebx + 094h]
and eax, 0FFFFFBFFh
or eax, 0300h
jmp short loc_55efe2
loc_55efbb:
mov edi, offset aDust
lea esi, [esp + 0B0h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_55efe8
mov eax, dword ptr [ebx + 094h]
and eax, 0FFFFFCFFh
or eax, 0400h
loc_55efe2:
mov dword ptr [ebx + 094h], eax
loc_55efe8:
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [ebx + 094h]
shl ecx, 0Bh
xor ecx, esi
and ecx, 0800h
mov eax, esi
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, eax
mov eax, dword ptr [esp + 08Ch]
shl eax, 0Ch
xor eax, ecx
and eax, 01000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 024h]
shl ecx, 0Dh
xor ecx, eax
and ecx, 02000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 064h]
shl eax, 0Eh
xor eax, ecx
and eax, 04000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 02Ch]
shl ecx, 0Fh
xor ecx, eax
and ecx, 08000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 088h]
shl eax, 010h
xor eax, ecx
and eax, 010000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 034h]
shl ecx, 011h
xor ecx, eax
and ecx, 020000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 06Ch]
shl eax, 012h
xor eax, ecx
and eax, 040000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 03Ch]
shl ecx, 013h
xor ecx, eax
and ecx, 080000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 080h]
shl eax, 014h
xor eax, ecx
and eax, 0100000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 044h]
shl ecx, 015h
xor ecx, eax
and ecx, 0200000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 074h]
shl eax, 016h
xor eax, ecx
and eax, 0400000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 04Ch]
shl ecx, 017h
xor ecx, eax
and ecx, 01800000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 084h]
shl eax, 019h
xor eax, ecx
and eax, 06000000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 054h]
shl ecx, 01Bh
xor ecx, eax
and ecx, 08000000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 07Ch]
shl eax, 01Ch
xor eax, ecx
and eax, 010000000h
xor eax, ecx
mov dword ptr [ebx + 094h], eax
mov ecx, dword ptr [esp + 010h]
shl ecx, 01Dh
xor ecx, eax
and ecx, 020000000h
xor ecx, eax
mov dword ptr [ebx + 094h], ecx
mov eax, dword ptr [esp + 018h]
shl eax, 01Eh
xor eax, ecx
and eax, 040000000h
xor eax, ecx
mov ecx, dword ptr [ebx + 098h]
mov dword ptr [ebx + 094h], eax
mov edx, dword ptr [esp + 020h]
and eax, 07FFFFFFFh
shl edx, 01Fh
or eax, edx
mov dword ptr [ebx + 094h], eax
mov eax, dword ptr [ebx + 098h]
xor eax, dword ptr [esp + 028h]
and eax, 1
xor ecx, eax
mov dword ptr [ebx + 098h], ecx
mov eax, dword ptr [esp + 030h]
add eax, eax
xor eax, ecx
and eax, 2
xor eax, ecx
mov dword ptr [ebx + 098h], eax
mov ecx, dword ptr [esp + 038h]
shl ecx, 2
xor ecx, eax
and ecx, 4
xor ecx, eax
mov dword ptr [ebx + 098h], ecx
mov edx, dword ptr [esp + 040h]
shl edx, 3
xor edx, ecx
and edx, 8
xor edx, ecx
mov dword ptr [ebx + 098h], edx
mov eax, dword ptr [esp + 048h]
shl eax, 4
xor eax, edx
and eax, 010h
xor eax, edx
mov dword ptr [ebx + 098h], eax
mov ecx, dword ptr [esp + 050h]
shl ecx, 5
xor ecx, eax
and ecx, 020h
xor ecx, eax
mov dword ptr [ebx + 098h], ecx
mov eax, dword ptr [esp + 058h]
shl eax, 6
xor eax, ecx
and eax, 040h
xor eax, ecx
mov dword ptr [ebx + 098h], eax
mov ecx, dword ptr [esp + 060h]
shl ecx, 7
xor ecx, eax
mov esi, dword ptr [esp + 078h]
and ecx, 080h
xor ecx, eax
mov dword ptr [ebx + 098h], ecx
mov eax, dword ptr [esp + 068h]
shl eax, 8
xor eax, ecx
and eax, 0100h
xor eax, ecx
mov dword ptr [ebx + 098h], eax
mov ecx, dword ptr [esp + 070h]
shl ecx, 9
xor ecx, eax
and ecx, 0200h
xor ecx, eax
mov dword ptr [ebx + 098h], ecx
loc_55f281:
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_55ebc2
pop edi
pop ebx
loc_55f294:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebp
add esp, 0140h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
