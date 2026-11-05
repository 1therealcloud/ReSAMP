.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera_obj2__destructor:near
extern CamPath_ctor_dtor:near
extern _ZN10CPlaceableD2Ev:near
extern _ZN4CCamD2Ev:near
extern _ZN7CMatrixD2Ev:near
extern _ZTV7CCamera:byte
extern __vector_destructor:near
extern _eh_handler_50a870:near
public _ZN7CCameraD2Ev
.text segment byte public use32 'CODE'
_ZN7CCameraD2Ev:
push -1
push offset _eh_handler_50a870
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV7CCamera
push offset CCamera_obj2__destructor
push 5
push 010h
lea eax, [esi + 0CF4h]
push eax
mov dword ptr [esp + 020h], 8
mov dword ptr [esi + 014h], 0
call near ptr __vector_destructor
lea ecx, [esi + 0ADCh]
mov byte ptr [esp + 010h], 7
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0A94h]
mov byte ptr [esp + 010h], 6
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0A4Ch]
mov byte ptr [esp + 010h], 5
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0A04h]
mov byte ptr [esp + 010h], 4
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 09BCh]
mov byte ptr [esp + 010h], 3
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0974h]
mov byte ptr [esp + 010h], 2
call near ptr _ZN7CMatrixD2Ev
push offset CamPath_ctor_dtor
push 4
push 4
lea ecx, [esi + 0960h]
push ecx
mov byte ptr [esp + 020h], 1
call near ptr __vector_destructor
push offset _ZN4CCamD2Ev
push 3
push 0238h
lea edx, [esi + 0174h]
push edx
mov byte ptr [esp + 020h], 0
call near ptr __vector_destructor
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN10CPlaceableD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
