.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _ZN10CStreaming16FlushRequestListEv:near
extern _ZN10CStreaming18LoadSceneCollisionERK7CVector:near
extern _ZN10CStreaming30RemoveUnusedModelsInLoadedListEv:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN10CTimeCycle19FindFarClipForCoorsE7CVector:near
extern _ZN5CGame19DrasticTidyUpMemoryEb:near
extern _ZN6CTimer4StopEv:near
extern _ZN6CTimer6UpdateEv:near
extern _ZN9CRenderer25RequestObjectsInDirectionERK7CVectorfi:near
extern sub_409210:near
extern unk_b6f97c:byte
public _ZN10CGameLogic25SortOutStreamingAndMemoryERK7CVectorf
.text segment byte public use32 'CODE'
_ZN10CGameLogic25SortOutStreamingAndMemoryERK7CVectorf:
push ecx
push esi
call near ptr _ZN6CTimer4StopEv
mov esi, dword ptr [esp + 0Ch]
sub esp, 0Ch
mov eax, esi
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN10CTimeCycle19FindFarClipForCoorsE7CVector
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr ds:[unk_b6f97c]
push ecx
push edx
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
call near ptr _ZN10CStreaming16FlushRequestListEv
push esi
call near ptr sub_409210
call near ptr _ZN10CStreaming30RemoveUnusedModelsInLoadedListEv
push 1
call near ptr _ZN5CGame19DrasticTidyUpMemoryEb
push esi
call near ptr _ZN10CStreaming18LoadSceneCollisionERK7CVector
mov eax, dword ptr [esp + 030h]
push 020h
push eax
push esi
call near ptr _ZN9CRenderer25RequestObjectsInDirectionERK7CVectorfi
push esi
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
add esp, 030h
pop esi
add esp, 4
jmp near ptr _ZN6CTimer6UpdateEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
