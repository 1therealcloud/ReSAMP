.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera_obj2__constructor:near
extern CCamera_obj2__destructor:near
extern CamPath_ctor_dtor:near
extern _ZN10CPlaceableC2Ev:near
extern _ZN4CCamC2Ev:near
extern _ZN4CCamD2Ev:near
extern _ZN7CCamera30InitialiseScriptableComponentsEv:near
extern _ZTV7CCamera:byte
extern __vector_constructor:near
extern _eh_handler_51a450:near
extern dummy_5097B0:near
public _ZN7CCameraC2Ev
.text segment byte public use32 'CODE'
_ZN7CCameraC2Ev:
push -1
push offset _eh_handler_51a450
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN10CPlaceableC2Ev
push offset _ZN4CCamD2Ev
push offset _ZN4CCamC2Ev
push 3
push 0238h
lea eax, [esi + 0174h]
xor ebx, ebx
push eax
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esi], offset _ZTV7CCamera
call near ptr __vector_constructor
push offset CamPath_ctor_dtor
push offset dummy_5097B0
push 4
push 4
lea ecx, [esi + 0960h]
push ecx
mov byte ptr [esp + 02Ch], 1
call near ptr __vector_constructor
lea edi, [esi + 0974h]
mov dword ptr [edi + 040h], ebx
mov dword ptr [edi + 044h], ebx
mov dword ptr [esi + 09FCh], ebx
mov dword ptr [esi + 0A00h], ebx
mov dword ptr [esi + 0A44h], ebx
mov dword ptr [esi + 0A48h], ebx
mov dword ptr [esi + 0A8Ch], ebx
mov dword ptr [esi + 0A90h], ebx
mov dword ptr [esi + 0AD4h], ebx
mov dword ptr [esi + 0AD8h], ebx
mov dword ptr [esi + 0B1Ch], ebx
mov dword ptr [esi + 0B20h], ebx
push offset CCamera_obj2__destructor
push offset CCamera_obj2__constructor
push 5
push 010h
lea edx, [esi + 0CF4h]
push edx
mov byte ptr [esp + 02Ch], 8
call near ptr __vector_constructor
mov ecx, esi
mov dword ptr [esi + 0CA0h], 1
mov byte ptr [esi + 053h], bl
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 0C54h], ebx
mov dword ptr [esi + 0C58h], ebx
call near ptr _ZN7CCamera30InitialiseScriptableComponentsEv
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
