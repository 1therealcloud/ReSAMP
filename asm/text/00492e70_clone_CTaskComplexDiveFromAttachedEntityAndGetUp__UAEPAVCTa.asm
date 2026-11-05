.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexEvasiveDiveAndGetUp@@QAE@PAVCEntity@@HPAURwV3D@@_N@Z:near
extern ??_7CTaskComplexDiveFromAttachedEntityAndGetUp@@6B@:byte
extern _ZN5CTasknwEj:near
extern _eh_handler_492e70:near
public ?clone@CTaskComplexDiveFromAttachedEntityAndGetUp@@UAEPAVCTask@@@Z
public loc_492ecd
.text segment byte public use32 'CODE'
?clone@CTaskComplexDiveFromAttachedEntityAndGetUp@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_492e70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
push edi
push 024h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 020h], eax
je short loc_492ecd
mov edx, dword ptr [edi + 010h]
push 1
lea ecx, [esp + 010h]
push ecx
push edx
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], eax
call near ptr ??0CTaskComplexEvasiveDiveAndGetUp@@QAE@PAVCEntity@@HPAURwV3D@@_N@Z
mov dword ptr [esi], offset ??_7CTaskComplexDiveFromAttachedEntityAndGetUp@@6B@
mov eax, esi
loc_492ecd:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
db 090h,090h
.text ends
end
