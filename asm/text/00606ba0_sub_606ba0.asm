.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z:near
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZTV25CEventAcquaintancePedHate:byte
extern __vt__CEventAcquaintancePedDislike:byte
extern __vt__CEventAcquaintancePedHateBadlyLit:byte
extern __vt__CEventAcquaintancePedLike:byte
extern __vt__CEventAcquaintancePedRespect:byte
extern __vt__CEventSeenCop:byte
extern _eh_handler_606ba0:near
extern fZero:byte
extern sub_603af0:near
extern sub_605550:near
extern unk_96913f:byte
public sub_606ba0
public loc_606bd1
public loc_606bec
public loc_606bfe
public loc_606c1f
public loc_606c4d
public loc_606c6c
public loc_606c7c
public loc_606c91
public loc_606cd9
public loc_606d10
public loc_606d56
public loc_606d87
public loc_606def
public loc_606df2
public loc_606e2e
public loc_606e33
public def_606BCA
public jpt_606BCA
.text segment byte public use32 'CODE'
sub_606ba0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_606ba0
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 040h
push ebx
push esi
xor ebx, ebx
cmp eax, 4
push edi
db 0Fh,087h,076h,02h,00h,00h ; ja 0x606e40
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x606e58]
dd offset jpt_606BCA
loc_606bd1:
mov eax, dword ptr [esp + 064h]
push eax
lea ecx, [esp + 010h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov esi, offset __vt__CEventAcquaintancePedRespect
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 054h], ebx
loc_606bec:
mov ecx, dword ptr [esp + 05Ch]
mov eax, dword ptr [ecx + 047Ch]
push ebx
lea edx, [esp + 010h]
push edx
jmp short loc_606c7c
loc_606bfe:
mov eax, dword ptr [esp + 064h]
push eax
lea ecx, [esp + 010h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov esi, offset __vt__CEventAcquaintancePedLike
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 054h], 1
jmp short loc_606bec
loc_606c1f:
mov eax, dword ptr [esp + 064h]
cmp dword ptr [eax + 0598h], 6
jne near ptr def_606BCA
push eax
lea ecx, [esp + 010h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov esi, offset __vt__CEventSeenCop
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 054h], 2
jmp short loc_606c6c
loc_606c4d:
mov edx, dword ptr [esp + 064h]
push edx
lea ecx, [esp + 010h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov esi, offset __vt__CEventAcquaintancePedDislike
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 054h], 3
loc_606c6c:
mov eax, dword ptr [esp + 05Ch]
mov eax, dword ptr [eax + 047Ch]
push ebx
lea ecx, [esp + 010h]
push ecx
loc_606c7c:
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 0Ch], esi
lea ecx, [esp + 0Ch]
jmp near ptr loc_606e2e
loc_606c91:
mov edi, dword ptr [esp + 05Ch]
mov esi, dword ptr [esp + 064h]
mov ecx, dword ptr [edi + 047Ch]
push ebx
push esi
call near ptr sub_605550
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_606d87
mov al, byte ptr ds:[unk_96913f]
fstp st(0)
db 03Ah,0C3h ; cmp al, bl
jne short loc_606d10
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_606cd9
push esi
push edi
call near ptr sub_603af0
add esp, 8
test al, al
jne short loc_606d10
loc_606cd9:
push esi
lea ecx, [esp + 010h]
call near ptr ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z
mov edi, dword ptr [edi + 047Ch]
push ebx
lea edx, [esp + 010h]
push edx
lea ecx, [edi + 068h]
mov dword ptr [esp + 05Ch], 5
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 0Ch], offset _ZTV25CEventAcquaintancePedHate
lea ecx, [esp + 0Ch]
jmp near ptr loc_606e2e
loc_606d10:
push esi
lea ecx, [esp + 010h]
call near ptr ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z
push edi
mov dword ptr [esp + 058h], 4
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
cmp eax, ebx
je short loc_606d56
lea ecx, [esp + 0Ch]
push ecx
lea ecx, [eax + 030h]
mov word ptr [esp + 01Eh], 05DEh
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
mov bl, al
mov dword ptr [esp + 0Ch], offset _ZTV25CEventAcquaintancePedHate
lea ecx, [esp + 0Ch]
jmp near ptr loc_606e33
loc_606d56:
mov edi, dword ptr [edi + 047Ch]
push ebx
lea edx, [esp + 010h]
push edx
lea ecx, [edi + 068h]
mov word ptr [esp + 022h], 03E8h
call near ptr _ZN11CEventGroup3AddER6CEventb
test eax, eax
setne bl
mov dword ptr [esp + 0Ch], offset _ZTV25CEventAcquaintancePedHate
lea ecx, [esp + 0Ch]
jmp near ptr loc_606e33
loc_606d87:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr def_606BCA
push esi
lea ecx, [esp + 028h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
mov dword ptr [esp + 024h], offset __vt__CEventAcquaintancePedHateBadlyLit
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 048h], edx
je short loc_606def
add eax, 030h
jmp short loc_606df2
loc_606def:
lea eax, [esi + 4]
loc_606df2:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 040h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 044h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 048h], eax
mov edi, dword ptr [edi + 047Ch]
push ebx
lea ecx, [esp + 028h]
push ecx
lea ecx, [edi + 068h]
mov dword ptr [esp + 05Ch], 6
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 024h], offset __vt__CEventAcquaintancePedHateBadlyLit
lea ecx, [esp + 024h]
loc_606e2e:
test eax, eax
setne bl
loc_606e33:
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN21CEventAcquaintancePedD2Ev
def_606BCA:
mov ecx, dword ptr [esp + 04Ch]
pop edi
pop esi
mov al, bl
pop ebx
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret 0Ch
mov edi, edi
jpt_606BCA:
dd offset loc_606bd1
dd offset loc_606bfe
dd offset loc_606c1f
dd offset loc_606c4d
dd offset loc_606c91
nop
nop
nop
nop
.text ends
end
