.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10ListItem_cD2Ev:near
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _eh_handler_4aa260:near
public _ZN10FxSystem_cD2Ev
public loc_4aa29c
public loc_4aa2ae
.text segment byte public use32 'CODE'
_ZN10FxSystem_cD2Ev:
push -1
push offset _eh_handler_4aa260
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov eax, dword ptr [esi + 074h]
test eax, eax
mov dword ptr [esp + 010h], 1
mov dword ptr [esi + 8], 0
je short loc_4aa29c
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4aa29c:
test byte ptr [esi + 062h], 1
je short loc_4aa2ae
mov eax, dword ptr [esi + 0Ch]
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_4aa2ae:
lea ecx, [esi + 084h]
mov byte ptr [esp + 010h], 0
mov dword ptr [esi + 07Ch], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN10ListItem_cD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
