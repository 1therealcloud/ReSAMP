.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTaskComplexSitDownThenIdleThenStandUp:byte
extern _eh_handler_6314a0:near
extern aAttractors:byte
public CTaskComplexSitDownThenIdleThenStandUp__dtor
public loc_6314e9
.text segment byte public use32 'CODE'
CTaskComplexSitDownThenIdleThenStandUp__dtor:
push -1
push offset _eh_handler_6314a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskComplexSitDownThenIdleThenStandUp
mov al, byte ptr [esi + 012h]
test al, al
mov dword ptr [esp + 010h], 0
je short loc_6314e9
push offset aAttractors
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 8
mov byte ptr [esi + 012h], 0
loc_6314e9:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
