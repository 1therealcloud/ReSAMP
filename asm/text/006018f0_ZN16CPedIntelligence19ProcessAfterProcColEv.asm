.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CLoadMonitor10StartTimerE9ELoadType:near
extern _ZN12CLoadMonitor8EndTimerE9ELoadType:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZNK12CTaskManager15GetSimplestTaskEi:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern g_LoadMonitor:byte
public _ZN16CPedIntelligence19ProcessAfterProcColEv
public loc_601953
public loc_601957
public loc_601975
public loc_60197d
public loc_601984
public loc_601985
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence19ProcessAfterProcColEv:
push ebp
push esi
push edi
mov edi, ecx
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor10StartTimerE9ELoadType
lea ebp, [edi + 4]
mov ecx, ebp
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_601985
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
test al, al
je short loc_601985
mov eax, dword ptr [edi]
mov edx, dword ptr [esi]
push ebx
push eax
mov ecx, esi
call dword ptr [edx + 020h]
mov bl, al
test bl, bl
jne short loc_601957
push 4
mov ecx, ebp
call near ptr _ZNK12CTaskManager15GetSimplestTaskEi
mov esi, eax
test esi, esi
je short loc_601953
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0Ch]
test al, al
je short loc_601953
mov ecx, dword ptr [edi]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 020h]
mov bl, al
loc_601953:
test bl, bl
je short loc_601984
loc_601957:
mov edx, dword ptr [edi]
mov eax, dword ptr [edx + 018h]
test eax, eax
je short loc_60197d
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edx + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_601975
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_60197d
loc_601975:
lea ecx, [edx + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_60197d:
mov ecx, dword ptr [edi]
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_601984:
pop ebx
loc_601985:
mov edi, dword ptr [edi]
and dword ptr [edi + 0474h], 0FFFFFBFFh
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor8EndTimerE9ELoadType
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
