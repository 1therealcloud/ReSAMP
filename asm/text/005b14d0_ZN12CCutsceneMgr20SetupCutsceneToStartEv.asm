.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CCutsceneMgr16ms_cutsceneTimerE:byte
extern _ZN12CCutsceneMgr17ms_cutsceneOffsetE:byte
extern _ZN12CCutsceneMgr18ms_numCutsceneObjsE:byte
extern _ZN12CCutsceneMgr19ms_pCutsceneObjectsE:byte
extern _ZN6CTimer6UpdateEv:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern fOne:byte
extern unk_85c6d4:byte
extern unk_bc3f14:byte
extern unk_bc4038:byte
extern unk_bc403c:byte
public _ZN12CCutsceneMgr20SetupCutsceneToStartEv
public loc_5b14f5
public loc_5b152f
public loc_5b1564
public loc_5b15a0
public loc_5b15e2
public loc_5b15f3
public loc_5b1640
public loc_5b1671
public loc_5b1680
public loc_5b16a5
public loc_5b16ca
public loc_5b16d3
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr20SetupCutsceneToStartEv:
fld dword ptr ds:[unk_bc403c]
sub esp, 028h
fadd dword ptr ds:[fOne]
push esi
mov esi, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
test esi, esi
fstp dword ptr ds:[unk_bc403c]
je near ptr loc_5b16d3
push edi
loc_5b14f5:
mov eax, dword ptr [esi*4 + unk_bc3f14]
mov ecx, dword ptr [eax + 018h]
dec esi
push ecx
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
add esp, 4
test eax, eax
je near ptr loc_5b1640
mov edi, dword ptr [esi*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
mov ecx, dword ptr [edi + 017Ch]
test ecx, ecx
je short loc_5b152f
and byte ptr [eax + 02Eh], 0BFh
or byte ptr [eax + 02Eh], 1
jmp near ptr loc_5b16a5
loc_5b152f:
mov edx, dword ptr [eax + 014h]
mov ecx, dword ptr [edx + 4]
cmp byte ptr [edx + 0Ah], 0
mov dl, byte ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
jne short loc_5b1564
shr dl, 1
add ecx, 014h
mov edx, dword ptr [ecx]
mov dword ptr [esp + 0Ch], edx
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
jmp short loc_5b15a0
loc_5b1564:
shr dl, 1
movsx edx, word ptr [ecx + 0Ah]
mov dword ptr [esp + 8], edx
movsx edx, word ptr [ecx + 0Ch]
fild dword ptr [esp + 8]
movsx ecx, word ptr [ecx + 0Eh]
fmul dword ptr ds:[unk_85c6d4]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], ecx
fmul dword ptr ds:[unk_85c6d4]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_85c6d4]
fstp dword ptr [esp + 014h]
loc_5b15a0:
fld dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
fadd st(0), st(2)
fld st(1)
fadd dword ptr ds:[unk_bc4038]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_bc403c]
fstp dword ptr [esp + 020h]
je short loc_5b15e2
fstp dword ptr [ecx + 030h]
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [edx + 034h], ecx
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [edx + 038h], ecx
jmp short loc_5b15f3
loc_5b15e2:
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [edi + 4]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [edi + 8], edx
mov dword ptr [edi + 0Ch], ecx
loc_5b15f3:
fld dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE]
mov edx, dword ptr [esi*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
fadd st(0), st(2)
add edx, 0184h
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fadd dword ptr ds:[unk_bc4038]
fstp dword ptr [esp + 028h]
fstp st(0)
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_bc403c]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], ecx
or byte ptr [eax + 02Eh], 1
jmp short loc_5b16a5
loc_5b1640:
mov eax, dword ptr [esi*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
fld dword ptr ds:[unk_bc403c]
mov ecx, dword ptr [eax + 014h]
fld dword ptr ds:[unk_bc4038]
test ecx, ecx
je short loc_5b1671
mov edx, dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE]
mov dword ptr [ecx + 030h], edx
mov ecx, dword ptr [eax + 014h]
fstp dword ptr [ecx + 034h]
mov edx, dword ptr [eax + 014h]
fstp dword ptr [edx + 038h]
jmp short loc_5b1680
loc_5b1671:
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE]
fstp dword ptr [eax + 8]
mov dword ptr [eax + 4], ecx
fstp dword ptr [eax + 0Ch]
loc_5b1680:
mov edx, dword ptr [esi*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
mov eax, dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE]
add edx, 0184h
mov dword ptr [edx], eax
mov ecx, dword ptr ds:[unk_bc4038]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr ds:[unk_bc403c]
mov dword ptr [edx + 8], eax
loc_5b16a5:
mov ecx, dword ptr [esi*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
push ecx
call near ptr _ZN6CWorld3AddEP7CEntity
mov ecx, dword ptr [esi*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
mov edx, dword ptr [ecx + 018h]
mov al, byte ptr [edx]
add esp, 4
cmp al, 2
jne short loc_5b16ca
call near ptr _ZN7CEntity13UpdateRpHAnimEv
loc_5b16ca:
test esi, esi
jne near ptr loc_5b14f5
pop edi
loc_5b16d3:
call near ptr _ZN6CTimer6UpdateEv
call near ptr _ZN6CTimer6UpdateEv
mov dword ptr ds:[_ZN12CCutsceneMgr16ms_cutsceneTimerE], 0
mov byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE], 1
pop esi
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
