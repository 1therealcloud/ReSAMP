.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleGunCtrl@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_61f3f0:near
public ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z
public loc_61f447
public loc_61f460
public loc_61f479
.text segment byte public use32 'CODE'
??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z:
push -1
push offset _eh_handler_61f3f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 01Ch]
xor ebx, ebx
cmp ecx, ebx
mov dword ptr [esi], offset ??_7CTaskSimpleGunCtrl@@6B@
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 024h], ebx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], ebx
mov byte ptr [esi + 8], bl
mov dword ptr [eax], ecx
je short loc_61f447
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61f447:
mov eax, dword ptr [esp + 020h]
cmp eax, ebx
je short loc_61f460
mov ecx, dword ptr [eax]
mov dword ptr [esi + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 018h], eax
loc_61f460:
mov eax, dword ptr [esp + 024h]
cmp eax, ebx
je short loc_61f479
mov ecx, dword ptr [eax]
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 020h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 024h], eax
loc_61f479:
mov eax, dword ptr [esp + 030h]
mov cl, byte ptr [esp + 028h]
mov dx, word ptr [esp + 02Ch]
mov dword ptr [esi + 028h], eax
mov byte ptr [esi + 02Eh], cl
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 034h], ebx
mov byte ptr [esi + 039h], bl
mov word ptr [esi + 02Ch], dx
mov dword ptr [esi + 030h], 03F800000h
mov byte ptr [esi + 038h], 1
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
