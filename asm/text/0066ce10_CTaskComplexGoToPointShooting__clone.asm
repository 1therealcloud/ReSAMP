.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGoToPointAiming__ctor:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskComplexGoToPointShooting:byte
extern _eh_handler_66ce10:near
public CTaskComplexGoToPointShooting__clone
public loc_66ce85
.text segment byte public use32 'CODE'
CTaskComplexGoToPointShooting__clone:
push -1
push offset _eh_handler_66ce10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 038h
mov esi, ecx
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 8], edi
xor eax, eax
cmp edi, eax
mov dword ptr [esp + 014h], eax
je short loc_66ce85
fld dword ptr [esi + 030h]
sub esp, 014h
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 02Ch]
mov ecx, esp
lea eax, [esi + 014h]
mov edx, dword ptr [eax]
fstp dword ptr [esp + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 0Ch]
push ecx
lea edx, [esi + 020h]
push edx
push eax
mov ecx, edi
call near ptr CTaskComplexGoToPointAiming__ctor
mov dword ptr [edi], offset __vt__CTaskComplexGoToPointShooting
mov eax, edi
loc_66ce85:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
