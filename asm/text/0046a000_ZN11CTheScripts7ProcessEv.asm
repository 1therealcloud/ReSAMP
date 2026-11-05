.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts14MissionCleanUpE:byte
extern _ZN11CTheScripts14ScriptsUpdatedE:byte
extern _ZN11CTheScripts14UpsideDownCarsE:byte
extern _ZN11CTheScripts14pActiveScriptsE:byte
extern _ZN11CTheScripts15UseTextCommandsE:byte
extern _ZN11CTheScripts16CommandsExecutedE:byte
extern _ZN11CTheScripts17DrawScriptSpheresEv:near
extern _ZN11CTheScripts18FailCurrentMissionE:byte
extern _ZN11CTheScripts22ProcessAllSearchLightsEv:near
extern _ZN11CTheScripts31NumberOfIntroTextLinesThisFrameE:byte
extern _ZN11CTheScripts32NumberOfIntroRectanglesThisFrameE:byte
extern _ZN11CTheScripts33ProcessWaitingForScriptBrainArrayEv:near
extern _ZN11CTheScripts9StuckCarsE:byte
extern _ZN14CLoadingScreen14NewChunkLoadedEv:near
extern _ZN14CRunningScript7ProcessEv:near
extern _ZN14CStuckCarCheck7ProcessEv:near
extern _ZN15CMissionCleanup42CheckIfCollisionHasLoadedForMissionObjectsEv:near
extern _ZN16CPedIntelligence20RecordEventForScriptEii:near
extern _ZN19CUpsideDownCarCheck12UpdateTimersEv:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN7CReplay4ModeE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_a489e0:byte
extern unk_a489e4:byte
extern unk_a913f2:byte
extern unk_a92d6c:byte
public _ZN11CTheScripts7ProcessEv
public loc_46a07c
public loc_46a0a0
public loc_46a1a0
public loc_46a1c1
public loc_46a1f0
public loc_46a22e
public loc_46a248
public loc_46a277
public loc_46a27b
public loc_46a27f
.text segment byte public use32 'CODE'
_ZN11CTheScripts7ProcessEv:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
sub esp, 010h
cmp al, 1
je near ptr loc_46a27f
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
push ebx
fmul dword ptr ds:[unk_858b38]
push ebp
xor ebx, ebx
push esi
fmul dword ptr ds:[unk_858c4c]
push edi
mov word ptr ds:[_ZN11CTheScripts16CommandsExecutedE], bx
mov word ptr ds:[_ZN11CTheScripts14ScriptsUpdatedE], bx
call near ptr __ftol2
mov ecx, offset _ZN11CTheScripts14UpsideDownCarsE
mov dword ptr [esp + 010h], eax
call near ptr _ZN19CUpsideDownCarCheck12UpdateTimersEv
mov ecx, offset _ZN11CTheScripts9StuckCarsE
call near ptr _ZN14CStuckCarCheck7ProcessEv
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup42CheckIfCollisionHasLoadedForMissionObjectsEv
call near ptr _ZN11CTheScripts17DrawScriptSpheresEv
call near ptr _ZN11CTheScripts22ProcessAllSearchLightsEv
call near ptr _ZN11CTheScripts33ProcessWaitingForScriptBrainArrayEv
mov al, byte ptr ds:[_ZN11CTheScripts18FailCurrentMissionE]
db 03Ah,0C3h ; cmp al, bl
jbe short loc_46a07c
dec al
mov byte ptr ds:[_ZN11CTheScripts18FailCurrentMissionE], al
loc_46a07c:
cmp byte ptr ds:[_ZN11CTheScripts15UseTextCommandsE], bl
je near ptr loc_46a1c1
mov esi, offset unk_a913f2
mov ebp, 060h
or edi, 0FFFFFFFFh
jmp short loc_46a0a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_46a0a0:
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 024h]
mov dword ptr [esi - 0Ah], 03EF5C28Fh
mov dword ptr [esi - 6], 03F8F5C29h
call near ptr _ZN5CRGBAC2Ehhhh
mov cl, byte ptr [eax]
mov byte ptr [esi - 2], cl
mov dl, byte ptr [eax + 1]
mov byte ptr [esi - 1], dl
mov cl, byte ptr [eax + 2]
mov byte ptr [esi], cl
mov dl, byte ptr [eax + 3]
push 080h
mov byte ptr [esi + 1], dl
push 080h
push 080h
push 080h
lea ecx, [esp + 028h]
mov byte ptr [esi + 2], bl
mov byte ptr [esi + 01Ah], bl
mov byte ptr [esi + 3], bl
mov byte ptr [esi + 4], bl
mov byte ptr [esi + 5], bl
mov dword ptr [esi + 6], 043360000h
mov dword ptr [esi + 0Ah], 044200000h
call near ptr _ZN5CRGBAC2Ehhhh
mov cl, byte ptr [eax]
mov byte ptr [esi + 0Eh], cl
mov dl, byte ptr [eax + 1]
mov byte ptr [esi + 0Fh], dl
mov cl, byte ptr [eax + 2]
push 0FFh
mov byte ptr [esi + 010h], cl
mov dl, byte ptr [eax + 3]
push ebx
push ebx
mov byte ptr [esi + 011h], dl
push ebx
lea ecx, [esp + 02Ch]
mov byte ptr [esi + 012h], 1
call near ptr _ZN5CRGBAC2Ehhhh
mov cl, byte ptr [eax]
mov byte ptr [esi + 013h], cl
mov dl, byte ptr [eax + 1]
mov byte ptr [esi + 014h], dl
mov cl, byte ptr [eax + 2]
mov byte ptr [esi + 015h], cl
mov dl, byte ptr [eax + 3]
mov byte ptr [esi + 016h], dl
lea ecx, [esi + 02Ah]
mov byte ptr [esi + 017h], 2
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], bl
mov dword ptr [esi + 01Eh], 1
mov dword ptr [esi + 022h], ebx
mov dword ptr [esi + 026h], ebx
xor eax, eax
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], eax
mov dword ptr [esi + 032h], edi
mov dword ptr [esi + 036h], edi
add esi, 044h
dec ebp
jne near ptr loc_46a0a0
mov word ptr ds:[_ZN11CTheScripts31NumberOfIntroTextLinesThisFrameE], bx
mov eax, offset unk_a92d6c
mov ecx, 080h
loc_46a1a0:
mov dword ptr [eax - 4], ebx
mov byte ptr [eax], bl
add eax, 03Ch
dec ecx
jne short loc_46a1a0
cmp byte ptr ds:[_ZN11CTheScripts15UseTextCommandsE], 1
mov word ptr ds:[_ZN11CTheScripts32NumberOfIntroRectanglesThisFrameE], bx
jne short loc_46a1c1
mov byte ptr ds:[_ZN11CTheScripts15UseTextCommandsE], bl
loc_46a1c1:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr ds:[unk_a489e0]
mov ecx, dword ptr ds:[unk_a489e4]
mov esi, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
add edx, eax
add ecx, eax
mov dword ptr ds:[unk_a489e0], edx
mov dword ptr ds:[unk_a489e4], ecx
call near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
cmp esi, ebx
je short loc_46a22e
loc_46a1f0:
inc word ptr ds:[_ZN11CTheScripts14ScriptsUpdatedE]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 0C0h]
mov edx, dword ptr [esi + 0BCh]
mov edi, dword ptr [esi]
add ecx, eax
add edx, eax
mov dword ptr [esi + 0C0h], ecx
mov ecx, esi
mov dword ptr [esi + 0BCh], edx
call near ptr _ZN14CRunningScript7ProcessEv
cmp edi, ebx
mov esi, edi
je short loc_46a22e
cmp byte ptr [edi + 0C4h], bl
jne short loc_46a1f0
loc_46a22e:
call near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov esi, dword ptr [ebp + 8]
cmp esi, ebx
je short loc_46a27b
mov edi, esi
imul edi, edi, 07C4h
loc_46a248:
mov edx, dword ptr [ebp + 4]
mov al, byte ptr [esi + edx*1 - 1]
dec esi
sub edi, 07C4h
test al, al
js short loc_46a277
mov eax, dword ptr [ebp]
add eax, edi
je short loc_46a277
cmp byte ptr [eax + 0484h], 2
jne short loc_46a277
mov ecx, dword ptr [eax + 047Ch]
push ebx
push ebx
call near ptr _ZN16CPedIntelligence20RecordEventForScriptEii
loc_46a277:
cmp esi, ebx
jne short loc_46a248
loc_46a27b:
pop edi
pop esi
pop ebp
pop ebx
loc_46a27f:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
