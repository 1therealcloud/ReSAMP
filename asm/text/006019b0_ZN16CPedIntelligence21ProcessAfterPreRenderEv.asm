.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CBike__bikeAnimFixIsHere:near
extern _RwV3dTransformPoint:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag:near
extern _ZN12CLoadMonitor10StartTimerE9ELoadType:near
extern _ZN12CLoadMonitor8EndTimerE9ELoadType:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern g_LoadMonitor:byte
public _ZN16CPedIntelligence21ProcessAfterPreRenderEv
public loc_601a35
public loc_601a95
public loc_601a97
public loc_601aa1
public loc_601b2d
public loc_601b2f
public loc_601b6f
public loc_601b96
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence21ProcessAfterPreRenderEv:
sub esp, 058h
push ebx
push esi
mov ebx, ecx
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor10StartTimerE9ELoadType
lea esi, [ebx + 4]
push 4
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601a35
push 4
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 0Ch]
test al, al
je short loc_601a35
push 4
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [ebx]
mov edx, dword ptr [eax]
push ecx
mov ecx, eax
call dword ptr [edx + 020h]
test al, al
je short loc_601a35
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601a35
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0133h
jne short loc_601a35
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [ebx]
mov edx, dword ptr [eax]
push ecx
mov ecx, eax
call dword ptr [edx + 020h]
loc_601a35:
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601aa1
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_601aa1
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601aa1
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601a95
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_601a95
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
jmp short loc_601a97
loc_601a95:
xor eax, eax
loc_601a97:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [eax]
push ecx
mov ecx, eax
call dword ptr [edx + 020h]
loc_601aa1:
mov eax, dword ptr [ebx]
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
mov ecx, dword ptr [edx + eax*1 + 05A0h]
cmp ecx, 012h
push ebp
lea ebp, [edx + eax*1 + 05A0h]
jne near ptr loc_601b6f
mov ecx, dword ptr [ebp + 018h]
test ecx, ecx
je near ptr loc_601b6f
mov eax, dword ptr [eax + 018h]
push edi
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edi, eax
push 018h
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push eax
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 034h]
push ecx
mov dword ptr [esp + 02Ch], 03D4CCCCDh
mov dword ptr [esp + 030h], 03D4CCCCDh
mov dword ptr [esp + 034h], 03E0F5C29h
call near ptr _RwV3dTransformPoint
mov eax, dword ptr [ebx]
mov eax, dword ptr [eax + 018h]
add esp, 01Ch
test eax, eax
je short loc_601b2d
mov eax, dword ptr [eax + 4]
add eax, 010h
jmp short loc_601b2f
loc_601b2d:
xor eax, eax
loc_601b2f:
mov edx, dword ptr [esp + 01Ch]
mov esi, eax
mov eax, dword ptr [esp + 020h]
mov ecx, 010h
lea edi, [esp + 028h]
rep movsd
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 058h], edx
lea edx, [esp + 028h]
push edx
mov dword ptr [esp + 060h], eax
mov dword ptr [esp + 064h], ecx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov ecx, dword ptr [ebp + 018h]
add esp, 4
lea eax, [esp + 028h]
push eax
call near ptr _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
pop edi
loc_601b6f:
mov ebx, dword ptr [ebx]
mov eax, dword ptr [ebx + 046Ch]
test ah, 1
pop ebp
je short loc_601b96
mov ecx, dword ptr [ebx + 058Ch]
test ecx, ecx
je short loc_601b96
cmp dword ptr [ecx + 0590h], 9
jne short loc_601b96
push ebx
call near ptr CBike__bikeAnimFixIsHere
loc_601b96:
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor8EndTimerE9ELoadType
pop esi
pop ebx
add esp, 058h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
