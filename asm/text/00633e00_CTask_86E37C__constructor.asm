.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86E37C:byte
extern _eh_handler_633e00:near
public CTask_86E37C__constructor
public loc_633ebe
public loc_633ec1
.text segment byte public use32 'CODE'
CTask_86E37C__constructor:
push -1
push offset _eh_handler_633e00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edi, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 050h]
mov ebx, dword ptr [esp + 03Ch]
xor edx, edx
mov dword ptr [esi + 02Ch], edi
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], ecx
lea edi, [esi + 030h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 040h]
lea eax, [esi + 01Ch]
mov ecx, edx
mov dword ptr [eax], ecx
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 044h]
mov dword ptr [esp + 014h], 03D4CCCCDh
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], ecx
mov dword ptr [edi + 8], ebx
mov bl, byte ptr [esp + 048h]
mov edi, dword ptr [esp + 04Ch]
mov ecx, edx
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 030h]
cmp ecx, edx
mov byte ptr [esi + 058h], bl
mov bl, byte ptr [esp + 054h]
lea eax, [esi + 028h]
mov dword ptr [esp + 024h], edx
mov dword ptr [esi], offset __vt__CTask_86E37C
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 018h], edx
mov dword ptr [esi + 010h], edx
mov word ptr [esi + 018h], 5
mov dword ptr [eax], ecx
mov dword ptr [esi + 03Ch], edi
mov dword ptr [esi + 044h], edx
mov byte ptr [esi + 059h], bl
mov dword ptr [esi + 054h], edx
je short loc_633ebe
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov byte ptr [esi + 040h], 1
jmp short loc_633ec1
loc_633ebe:
mov byte ptr [esi + 040h], dl
loc_633ec1:
mov ecx, dword ptr [esp + 01Ch]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 02Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
