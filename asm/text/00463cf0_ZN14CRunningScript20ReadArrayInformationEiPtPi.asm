.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN14CRunningScript20ReadArrayInformationEiPtPi
public loc_463d1d
public loc_463d32
public loc_463d36
public loc_463d38
public loc_463d4a
.text segment byte public use32 'CODE'
_ZN14CRunningScript20ReadArrayInformationEiPtPi:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
push esi
mov esi, dword ptr [esp + 0Ch]
add eax, 2
mov word ptr [esi], dx
mov si, word ptr [eax]
mov dx, word ptr [eax + 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_463d1d
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
jmp short loc_463d38
loc_463d1d:
push ebx
mov bl, byte ptr [ecx + 0DCh]
test bl, bl
pop ebx
je short loc_463d32
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
jmp short loc_463d36
loc_463d32:
lea edx, [ecx + edx*4 + 03Ch]
loc_463d36:
mov edx, dword ptr [edx]
loc_463d38:
mov esi, dword ptr [esp + 010h]
mov dword ptr [esi], edx
mov edx, dword ptr [esp + 8]
test edx, edx
pop esi
je short loc_463d4a
mov dword ptr [ecx + 014h], eax
loc_463d4a:
ret 0Ch
db 090h,090h,090h
.text ends
end
