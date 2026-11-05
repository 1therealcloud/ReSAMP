.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__CurrentWorldZone:byte
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN11CPopulation10ms_nNumCopE:byte
extern _ZN11CPopulation11ms_nNumGangE:byte
extern _ZN11CPopulation13ms_nTotalPedsE:byte
extern _ZN11CPopulation14ms_nNumCivMaleE:byte
extern _ZN11CPopulation15AddToPopulationEffff:near
extern _ZN11CPopulation16ManagePopulationEv:near
extern _ZN11CPopulation16ms_nNumCivFemaleE:byte
extern _ZN11CPopulation16ms_nNumEmergencyE:byte
extern _ZN11CPopulation16ms_nTotalCivPedsE:byte
extern _ZN11CPopulation17ms_nTotalGangPedsE:byte
extern _ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii:near
extern _ZN11CPopulation24m_CountDownToPedsAtStartE:byte
extern _ZN11CPopulation25GeneratePedsAtStartOfGameEv:near
extern _ZN11CPopulation25PedCreationDistMultiplierEv:near
extern _ZN11CPopulation27RemovePedsIfThePoolGetsFullEv:near
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN8CWeather13WeatherRegionE:byte
extern unk_85862c:byte
extern unk_858fe8:byte
extern unk_86c850:byte
extern unk_86d284:byte
extern unk_b6f11c:byte
extern unk_c0ec40:byte
extern unk_c0ec44:byte
extern unk_c0ec48:byte
extern unk_c0ec4c:byte
extern unk_c0ec50:byte
extern unk_c0ec54:byte
extern unk_c0ec58:byte
extern unk_c0ec5c:byte
extern unk_c0ec60:byte
public _ZN11CPopulation6UpdateEb
public loc_616664
public loc_616670
public loc_61667c
public loc_616686
public loc_6166b9
public loc_61683f
public loc_616844
.text segment byte public use32 'CODE'
_ZN11CPopulation6UpdateEb:
movsx eax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
cmp eax, 4
push esi
db 077h,029h ; ja 0x616686
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x616844]
dd offset loc_616844
loc_616664:
mov dword ptr ds:[CPopulation__CurrentWorldZone], 0
jmp short loc_616686
loc_616670:
mov dword ptr ds:[CPopulation__CurrentWorldZone], 1
jmp short loc_616686
loc_61667c:
mov dword ptr ds:[CPopulation__CurrentWorldZone], 2
loc_616686:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_61683f
call near ptr _ZN11CPopulation16ManagePopulationEv
call near ptr _ZN11CPopulation27RemovePedsIfThePoolGetsFullEv
mov al, byte ptr ds:[_ZN11CPopulation24m_CountDownToPedsAtStartE]
test al, al
je short loc_6166b9
dec al
mov byte ptr ds:[_ZN11CPopulation24m_CountDownToPedsAtStartE], al
jne near ptr loc_61683f
pop esi
jmp near ptr _ZN11CPopulation25GeneratePedsAtStartOfGameEv
loc_6166b9:
mov eax, dword ptr ds:[_ZN11CPopulation14ms_nNumCivMaleE]
mov ecx, dword ptr ds:[_ZN11CPopulation16ms_nNumCivFemaleE]
mov edx, dword ptr ds:[unk_c0ec40]
mov esi, dword ptr ds:[unk_c0ec48]
add ecx, eax
mov eax, dword ptr ds:[_ZN11CPopulation11ms_nNumGangE]
add eax, edx
add eax, dword ptr ds:[unk_c0ec44]
mov edx, dword ptr ds:[unk_c0ec4c]
add eax, esi
mov esi, dword ptr ds:[unk_c0ec50]
add eax, edx
mov edx, dword ptr ds:[unk_c0ec54]
add eax, esi
mov esi, dword ptr ds:[unk_c0ec58]
add eax, edx
mov edx, dword ptr ds:[unk_c0ec5c]
add eax, esi
mov esi, dword ptr ds:[unk_c0ec60]
add eax, edx
mov edx, dword ptr ds:[_ZN11CPopulation10ms_nNumCopE]
add eax, esi
mov esi, dword ptr ds:[_ZN11CPopulation16ms_nNumEmergencyE]
add esi, edx
add esi, eax
mov dword ptr ds:[_ZN11CPopulation17ms_nTotalGangPedsE], eax
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
add esi, ecx
test al, al
mov dword ptr ds:[_ZN11CPopulation16ms_nTotalCivPedsE], ecx
mov dword ptr ds:[_ZN11CPopulation13ms_nTotalPedsE], esi
jne near ptr loc_61683f
mov al, byte ptr [esp + 8]
test al, al
je near ptr loc_61683f
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_858fe8]
push ecx
fstp dword ptr [esp]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_858fe8]
push ecx
fsub dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_b6f11c]
push ecx
fmul dword ptr ds:[unk_86d284]
fstp dword ptr [esp]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_b6f11c]
push ecx
fmul dword ptr ds:[unk_86c850]
fstp dword ptr [esp]
call near ptr _ZN11CPopulation15AddToPopulationEffff
add esp, 010h
test al, al
je near ptr loc_61683f
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push eax
call near ptr _Z23FindPlayerCentreOfWorldi
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
xor ecx, ecx
add esp, 4
test edx, edx
setne cl
push 1
mov esi, eax
lea ecx, [ecx*8 - 1]
push ecx
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_858fe8]
push ecx
fstp dword ptr [esp]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_858fe8]
push ecx
fsub dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_b6f11c]
push ecx
fmul dword ptr ds:[unk_86d284]
fstp dword ptr [esp]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_b6f11c]
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
sub esp, 010h
fmul dword ptr ds:[unk_86c850]
mov edx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esi + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii
add esp, 024h
loc_61683f:
pop esi
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_616844:
dd offset loc_616664
dd offset loc_616664
dd offset loc_616670
dd offset loc_61667c
dd offset loc_616664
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
