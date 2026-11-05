.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventBuildingCollision:byte
extern _eh_handler_4acf00:near
public CEventBuildingCollision__ctor
public loc_4acf8d
.text segment byte public use32 'CODE'
CEventBuildingCollision__ctor:
push -1
push offset _eh_handler_4acf00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
xor edx, edx
push edi
mov dword ptr [esp + 010h], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov ax, word ptr [esp + 024h]
mov cx, word ptr [esp + 038h]
mov ebx, dword ptr [esp + 030h]
mov word ptr [esi + 0Ch], ax
mov eax, dword ptr [esp + 028h]
mov word ptr [esi + 0Eh], cx
mov ecx, dword ptr [esp + 02Ch]
cmp ecx, edx
mov dword ptr [esi + 010h], eax
mov dword ptr [esi], offset __vt__CEventBuildingCollision
mov dword ptr [esi + 014h], ecx
mov ebp, dword ptr [ebx]
lea eax, [esi + 014h]
lea edi, [esi + 018h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [edi + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [esp + 034h]
mov ebp, dword ptr [ebx]
lea edi, [esi + 024h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [edi + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [edi + 8], ebx
je short loc_4acf8d
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4acf8d:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
