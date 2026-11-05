.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile20SetupSuspensionLinesEv:near
extern _ZN11CAutomobileC2Eihh:near
extern _ZN13CRideAnimDataC2Ev:near
extern _ZTV9CQuadBike:byte
extern _eh_handler_6ce370:near
extern unk_c3491c:byte
public _ZN9CQuadBikeC2Eih
.text segment byte public use32 'CODE'
_ZN9CQuadBikeC2Eih:
push -1
push offset _eh_handler_6ce370
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 018h]
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
push edi
xor ebx, ebx
push ebx
push eax
mov esi, ecx
push ebp
mov dword ptr [esp + 01Ch], esi
call near ptr _ZN11CAutomobileC2Eihh
lea edi, [esi + 098Ch]
mov ecx, edi
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esi], offset _ZTV9CQuadBike
call near ptr _ZN13CRideAnimDataC2Ev
mov ebp, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [edi], 0Ah
movzx ecx, byte ptr [ebp + 04Ah]
shl ecx, 6
add ecx, offset unk_c3491c
mov dword ptr [esi + 0988h], ecx
mov ecx, esi
mov byte ptr [esp + 01Ch], 1
mov dword ptr [esi + 0594h], 2
mov dword ptr [esi + 09ACh], ebx
mov dword ptr [esi + 09B0h], ebx
mov dword ptr [esi + 09B4h], ebx
mov dword ptr [esi + 09A8h], 03F800000h
call near ptr _ZN11CAutomobile20SetupSuspensionLinesEv
mov al, byte ptr [esi + 09B8h]
mov ecx, dword ptr [esp + 014h]
and al, 0FEh
mov byte ptr [esi + 09B8h], al
pop edi
mov dword ptr [esi + 0494h], ebx
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
