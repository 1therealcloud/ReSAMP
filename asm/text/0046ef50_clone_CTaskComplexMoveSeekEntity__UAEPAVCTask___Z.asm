.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveSeekEntity__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_46ef50:near
public ?clone@CTaskComplexMoveSeekEntity@@UAEPAVCTask@@@Z
public loc_46efb2
public loc_46efb4
.text segment byte public use32 'CODE'
?clone@CTaskComplexMoveSeekEntity@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_46ef50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 04Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_46efb2
mov edx, dword ptr [esi + 024h]
xor ecx, ecx
mov cl, byte ptr [esi + 048h]
push 1
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexMoveSeekEntity__ctor
jmp short loc_46efb4
loc_46efb2:
xor eax, eax
loc_46efb4:
mov edx, dword ptr [esi + 044h]
mov dword ptr [eax + 044h], edx
mov cl, byte ptr [esi + 048h]
mov dl, byte ptr [eax + 048h]
xor cl, dl
and cl, 8
xor dl, cl
mov ecx, dword ptr [esp + 8]
mov byte ptr [eax + 048h], dl
fld dword ptr [esi + 020h]
fstp dword ptr [eax + 020h]
mov edx, dword ptr [esi + 044h]
mov dword ptr [eax + 044h], edx
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
