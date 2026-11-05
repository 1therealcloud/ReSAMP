.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern TheCamera:byte
extern TheText:byte
extern _?CSDatFileLoaded:byte
extern _?CS_Text_Onscreentime:byte
extern _?StyledText_2:byte
extern _Z31UpdateCutsceneObjectBoundingBoxP7RpClumpi:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN10FxSystem_c4StopEv:near
extern _ZN12CAudioEngine21DisableEffectsLoadingEv:near
extern _ZN12CAudioEngine26PlayPreloadedCutsceneTrackEv:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CCutsceneMgr14FinishCutsceneEv:near
extern _ZN12CCutsceneMgr15ms_cutsceneNameE:byte
extern _ZN12CCutsceneMgr16ms_cutsceneTimerE:byte
extern _ZN12CCutsceneMgr16ms_numTextOutputE:byte
extern _ZN12CCutsceneMgr17ms_currTextOutputE:byte
extern _ZN12CCutsceneMgr17ms_cutsceneOffsetE:byte
extern _ZN12CCutsceneMgr18ms_numCutsceneObjsE:byte
extern _ZN12CCutsceneMgr19ms_pCutsceneObjectsE:byte
extern _ZN12CCutsceneMgr20HideRequestedObjectsEv:near
extern _ZN12CCutsceneMgr20SetupCutsceneToStartEv:near
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
extern _ZN12CCutsceneMgr21ms_cutscenePlayStatusE:byte
extern _ZN12CCutsceneMgr21ms_wasCutsceneSkippedE:byte
extern _ZN12CCutsceneMgr24LoadCutsceneData_loadingEv:near
extern _ZN12CCutsceneMgr32IsCutsceneSkipButtonBeingPressedEv:near
extern _ZN23CAEPedSpeechAudioEntity19DisableAllPedSpeechEv:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN7CCamera21GetCutSceneFinishTimeEv:near
extern _ZN7CCamera4FadeEfs:near
extern _ZN9CIplStore19AddIplsNeededAtPosnERK7CVector:near
extern _ZN9CMessages15AddMessageJumpQEPKcPtjtb:near
extern __ftol2:near
extern aFinale:byte
extern strcasecmp:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_bc1cf8:byte
extern unk_bc1d94:byte
extern unk_bc2ec0:byte
extern unk_bc2fc0:byte
extern unk_bc3ffc:byte
public _ZN12CCutsceneMgr14Update_overlayEv
public loc_5b1746
public loc_5b1765
public loc_5b179e
public loc_5b17a6
public loc_5b17ac
public loc_5b17f0
public loc_5b1818
public loc_5b1836
public loc_5b1843
public loc_5b1891
public loc_5b18a0
public loc_5b18c6
public loc_5b18d0
public loc_5b1947
public loc_5b1964
public loc_5b1966
public loc_5b1968
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr14Update_overlayEv:
push offset _ZN12CCutsceneMgr17ms_cutsceneOffsetE
call near ptr _ZN9CIplStore19AddIplsNeededAtPosnERK7CVector
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE]
add esp, 4
cmp eax, 1
jne short loc_5b1746
call near ptr _ZN6CTimer7SuspendEv
call near ptr _ZN12CCutsceneMgr24LoadCutsceneData_loadingEv
jmp near ptr _ZN6CTimer6ResumeEv
loc_5b1746:
cmp eax, 2
db 0Fh,085h,017h,02h,00h,00h ; jne 0x5b1966
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_cutscenePlayStatusE]
push ebx
dec eax
xor ebx, ebx
cmp eax, 3
push ebp
db 077h,04Eh ; ja 0x5b17ac
db 0FFh,024h,085h,068h,019h,05Bh,00h ; jmp dword ptr [eax*4 + 0x5b1968]
loc_5b1765:
call near ptr _ZN12CCutsceneMgr20SetupCutsceneToStartEv
call near ptr _ZN12CCutsceneMgr20HideRequestedObjectsEv
push offset aFinale
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_5b179e
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine21DisableEffectsLoadingEv
call near ptr _ZN23CAEPedSpeechAudioEntity19DisableAllPedSpeechEv
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine26PlayPreloadedCutsceneTrackEv
loc_5b179e:
inc dword ptr ds:[_ZN12CCutsceneMgr21ms_cutscenePlayStatusE]
jmp short loc_5b17ac
loc_5b17a6:
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_cutscenePlayStatusE], ebx
loc_5b17ac:
cmp byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE], bl
je near ptr loc_5b1964
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
push esi
fmul dword ptr ds:[unk_858b38]
push edi
fadd dword ptr ds:[_ZN12CCutsceneMgr16ms_cutsceneTimerE]
fst dword ptr ds:[_ZN12CCutsceneMgr16ms_cutsceneTimerE]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ebp, eax
mov eax, dword ptr ds:[unk_bc3ffc]
xor edi, edi
cmp eax, ebx
jle short loc_5b1843
mov esi, offset unk_bc1d94
nop
loc_5b17f0:
cmp byte ptr [esi + 044h], bl
je short loc_5b1818
mov eax, dword ptr [esi + 4]
cmp eax, -1
je short loc_5b1818
mov ecx, dword ptr [esi - 4]
cmp ecx, ebx
je short loc_5b1818
mov edx, dword ptr [esi]
add edx, eax
cmp ebp, edx
jbe short loc_5b1818
call near ptr _ZN10FxSystem_c4StopEv
mov byte ptr [esi + 044h], bl
mov byte ptr [esi + 045h], 1
loc_5b1818:
mov ecx, dword ptr [esi - 4]
cmp ecx, ebx
je short loc_5b1836
cmp byte ptr [esi + 044h], bl
jne short loc_5b1836
cmp ebp, dword ptr [esi]
jb short loc_5b1836
cmp byte ptr [esi + 045h], bl
jne short loc_5b1836
call near ptr _ZN10FxSystem_c4PlayEv
mov byte ptr [esi + 044h], 1
loc_5b1836:
mov eax, dword ptr ds:[unk_bc3ffc]
inc edi
add esi, 06Ch
cmp edi, eax
jl short loc_5b17f0
loc_5b1843:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr17ms_currTextOutputE]
cmp eax, dword ptr ds:[_ZN12CCutsceneMgr16ms_numTextOutputE]
jge short loc_5b1891
cmp ebp, dword ptr [eax*4 + unk_bc2ec0]
jbe short loc_5b1891
lea eax, [eax*8 + unk_bc2fc0]
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr17ms_currTextOutputE]
mov edx, dword ptr [ecx*4 + _?CS_Text_Onscreentime]
push 1
push 1
push edx
push eax
call near ptr _ZN9CMessages15AddMessageJumpQEPKcPtjtb
mov eax, dword ptr ds:[_ZN12CCutsceneMgr17ms_currTextOutputE]
add esp, 010h
inc eax
mov dword ptr ds:[_ZN12CCutsceneMgr17ms_currTextOutputE], eax
loc_5b1891:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
xor esi, esi
cmp eax, ebx
jle short loc_5b18d0
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b18a0:
mov ecx, dword ptr [esi*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
movsx eax, word ptr [ecx + 022h]
cmp eax, 012Ch
jl short loc_5b18c6
cmp eax, 013Fh
jg short loc_5b18c6
push eax
mov eax, dword ptr [ecx + 018h]
push eax
call near ptr _Z31UpdateCutsceneObjectBoundingBoxP7RpClumpi
add esp, 8
loc_5b18c6:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
inc esi
cmp esi, eax
jl short loc_5b18a0
loc_5b18d0:
cmp byte ptr ds:[_?CSDatFileLoaded], bl
pop edi
pop esi
je near ptr loc_5b1964
push offset aFinale
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_5b1964
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
cmp word ptr [ecx + unk_b6f1a8], 011h
jne short loc_5b1964
cmp dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE], 2
jne short loc_5b1964
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21GetCutSceneFinishTimeEv
add ebp, 03E8h
cmp ebp, eax
jbe short loc_5b1947
cmp byte ptr ds:[unk_bc1cf8], bl
jne short loc_5b1947
push ebx
push 03F800000h
mov ecx, offset TheCamera
mov byte ptr ds:[unk_bc1cf8], 1
call near ptr _ZN7CCamera4FadeEfs
loc_5b1947:
call near ptr _ZN12CCutsceneMgr32IsCutsceneSkipButtonBeingPressedEv
test al, al
je short loc_5b1964
pop ebp
mov byte ptr ds:[_?StyledText_2], bl
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_wasCutsceneSkippedE], 1
pop ebx
jmp near ptr _ZN12CCutsceneMgr14FinishCutsceneEv
loc_5b1964:
pop ebp
pop ebx
loc_5b1966:
ret
db 090h
loc_5b1968:
dd offset loc_5b1765
db 09Eh,017h,05Bh,00h,09Eh,017h,05Bh,00h,0A6h,017h,05Bh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
