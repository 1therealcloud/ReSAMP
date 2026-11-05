.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern __vt__CTaskSimpleAffectSecondaryBehaviour:byte
extern _eh_handler_6912c0:near
public CTaskSimpleAffectSecondaryBehaviour__dtor
public loc_6912f8
.text segment byte public use32 'CODE'
CTaskSimpleAffectSecondaryBehaviour__dtor:
push -1
push offset _eh_handler_6912c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleAffectSecondaryBehaviour
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_6912f8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_6912f8:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
