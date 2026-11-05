.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DialogFunc:near
extern GcurSelVM:byte
extern GetRefreshRate:near
extern GetVideoModeStringArray_:near
extern RwEngineSetVideoMode:near
extern Text:byte
extern _GtaAppName:byte
extern _RwD3D9EngineSetMultiSamplingLevels:near
extern _RwD3D9EngineSetRefreshRate:near
extern _Z20RwEngineSetSubSystemi:near
extern _Z24RwEngineGetNumSubSystemsv:near
extern _Z24RwEngineGetNumVideoModesv:near
extern _Z24RwEngineGetSubSystemInfoP15RwSubSystemInfoi:near
extern _Z24RwEngineGetVideoModeInfoP11RwVideoModei:near
extern _Z27RwEngineGetCurrentSubSystemv:near
extern __imp__DialogBoxParamA@20:byte
extern __imp__MessageBoxA@16:byte
extern _videoModeNotSelected:byte
extern monitorCount:byte
extern multiMonitor_?:byte
extern subsystemInfo:byte
extern uiAdapter:byte
extern unk_ba679c:byte
extern unk_ba6810:byte
extern unk_ba681c:byte
extern unk_ba6820:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c17054:byte
extern unk_c92104:byte
extern unk_c92108:byte
extern unk_c92118:byte
public _Z14psSelectDevicev
public loc_7461cb
public loc_7461d6
public loc_7461ed
public loc_746211
public loc_746219
public loc_74624f
public loc_746273
public loc_7462c5
public loc_7462d1
public loc_746326
public loc_746349
public loc_746362
public loc_746371
public loc_7463b8
public loc_7463c0
public loc_7463d4
.text segment byte public use32 'CODE'
_Z14psSelectDevicev:
mov eax, dword ptr ds:[multiMonitor_?]
sub esp, 01Ch
test eax, eax
push ebx
push ebp
push esi
push edi
jne short loc_746211
mov eax, dword ptr ds:[unk_c17054]
mov ebp, dword ptr [eax]
mov ebx, dword ptr [eax + 4]
call near ptr _Z24RwEngineGetNumSubSystemsv
test eax, eax
mov dword ptr ds:[monitorCount], eax
je near ptr loc_7463d4
cmp eax, 010h
jle short loc_7461cb
mov eax, 010h
mov dword ptr ds:[monitorCount], eax
loc_7461cb:
xor esi, esi
test eax, eax
jle short loc_7461ed
mov edi, offset subsystemInfo
loc_7461d6:
push esi
push edi
call near ptr _Z24RwEngineGetSubSystemInfoP15RwSubSystemInfoi
mov eax, dword ptr ds:[monitorCount]
add esp, 8
inc esi
add edi, 050h
cmp esi, eax
jl short loc_7461d6
loc_7461ed:
call near ptr _Z27RwEngineGetCurrentSubSystemv
mov dword ptr ds:[uiAdapter], eax
mov edx, dword ptr ds:[unk_c92104]
mov eax, dword ptr ds:[unk_c92108]
rdtsc
mov dword ptr ds:[unk_c92104], edx
mov dword ptr ds:[unk_c92108], eax
jmp short loc_746219
loc_746211:
mov ebp, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 010h]
loc_746219:
mov eax, dword ptr ds:[monitorCount]
mov edi, 1
cmp eax, edi
jle short loc_746273
mov eax, dword ptr ds:[multiMonitor_?]
test eax, eax
mov dword ptr ds:[unk_c92118], edi
jne short loc_74624f
push 0
push offset DialogFunc
push ebp
push 068h
push ebx
call dword ptr ds:[__imp__DialogBoxParamA@20]
test eax, eax
je near ptr loc_7463d4
loc_74624f:
mov eax, dword ptr ds:[uiAdapter]
push eax
call near ptr _Z20RwEngineSetSubSystemi
add esp, 4
test eax, eax
je near ptr loc_7463d4
mov ecx, dword ptr ds:[GcurSelVM]
push ecx
lea edx, [esp + 018h]
push edx
jmp short loc_7462d1
loc_746273:
mov eax, dword ptr ds:[uiAdapter]
push eax
mov dword ptr ds:[unk_c92118], 0
call near ptr _Z20RwEngineSetSubSystemi
add esp, 4
test eax, eax
je near ptr loc_7463d4
mov eax, dword ptr ds:[multiMonitor_?]
test eax, eax
jne short loc_7462c5
call near ptr GetVideoModeStringArray_
mov ecx, dword ptr ds:[unk_ba6820]
cmp dword ptr [eax + ecx*4], 0
je near ptr loc_746362
test ecx, ecx
je near ptr loc_746362
mov dword ptr ds:[unk_ba681c], ecx
mov dword ptr ds:[GcurSelVM], ecx
loc_7462c5:
mov edx, dword ptr ds:[GcurSelVM]
push edx
lea eax, [esp + 018h]
push eax
loc_7462d1:
call near ptr _Z24RwEngineGetVideoModeInfoP11RwVideoModei
mov ecx, dword ptr ds:[GcurSelVM]
add esp, 8
push ecx
mov dword ptr ds:[unk_ba679c], 0
call near ptr RwEngineSetVideoMode
add esp, 4
test eax, eax
je near ptr loc_7463d4
test byte ptr [esp + 020h], 1
je short loc_746349
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
push edx
push eax
push ecx
call near ptr GetRefreshRate
add esp, 0Ch
cmp eax, -1
je short loc_746326
push eax
call near ptr _RwD3D9EngineSetRefreshRate
add esp, 4
loc_746326:
test byte ptr [esp + 020h], 1
je short loc_746349
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[unk_c17054]
mov dword ptr ds:[unk_c17044], edx
mov dword ptr ds:[unk_c17048], eax
mov dword ptr [ecx + 8], edi
loc_746349:
mov edx, dword ptr ds:[unk_ba6810]
push edx
call near ptr _RwD3D9EngineSetMultiSamplingLevels
add esp, 4
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_746362:
mov ebp, 0320h
mov ebx, 0258h
mov esi, 020h
loc_746371:
call near ptr _Z24RwEngineGetNumVideoModesv
mov ecx, dword ptr ds:[GcurSelVM]
cmp ecx, eax
jge short loc_7463c0
push ecx
lea ecx, [esp + 018h]
push ecx
call near ptr _Z24RwEngineGetVideoModeInfoP11RwVideoModei
mov eax, dword ptr ds:[_videoModeNotSelected]
add esp, 8
test eax, eax
je near ptr loc_7462c5
cmp dword ptr [esp + 014h], ebp
jne short loc_7463b8
cmp dword ptr [esp + 018h], ebx
jne short loc_7463b8
cmp dword ptr [esp + 01Ch], esi
jne short loc_7463b8
test byte ptr [esp + 020h], 1
jne near ptr loc_7462c5
loc_7463b8:
inc dword ptr ds:[GcurSelVM]
jmp short loc_746371
loc_7463c0:
push 0
push offset _GtaAppName
push offset Text
push 0
call dword ptr ds:[__imp__MessageBoxA@16]
loc_7463d4:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 01Ch
ret
db 090h,090h
.text ends
end
