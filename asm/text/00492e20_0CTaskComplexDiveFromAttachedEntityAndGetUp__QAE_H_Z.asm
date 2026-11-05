.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexEvasiveDiveAndGetUp@@QAE@PAVCEntity@@HPAURwV3D@@_N@Z:near
extern ??_7CTaskComplexDiveFromAttachedEntityAndGetUp@@6B@:byte
public ??0CTaskComplexDiveFromAttachedEntityAndGetUp@@QAE@H@Z
.text segment byte public use32 'CODE'
??0CTaskComplexDiveFromAttachedEntityAndGetUp@@QAE@H@Z:
sub esp, 0Ch
push esi
push 1
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
lea eax, [esp + 8]
push eax
push ecx
push 0
mov ecx, esi
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr ??0CTaskComplexEvasiveDiveAndGetUp@@QAE@PAVCEntity@@HPAURwV3D@@_N@Z
mov dword ptr [esi], offset ??_7CTaskComplexDiveFromAttachedEntityAndGetUp@@6B@
mov eax, esi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
