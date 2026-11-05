.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN14CRunningScript24GetIndexOfGlobalVariableEv
public loc_464748
public loc_464767
public loc_464777
public loc_464785
.text segment byte public use32 'CODE'
_ZN14CRunningScript24GetIndexOfGlobalVariableEv:
push ecx
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
movsx eax, dl
sub eax, 2
je short loc_464777
sub eax, 5
jne short loc_464785
mov eax, dword ptr [ecx + 014h]
push esi
mov si, word ptr [eax + 2]
add eax, 2
mov dx, word ptr [eax + 2]
push edi
mov di, word ptr [eax - 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_464748
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
lea eax, [edi + edx*4]
pop edi
pop esi
pop ecx
ret
loc_464748:
push ebx
mov bl, byte ptr [ecx + 0DCh]
test bl, bl
pop ebx
je short loc_464767
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
lea eax, [edi + edx*4]
pop edi
pop esi
pop ecx
ret
loc_464767:
lea edx, [ecx + edx*4 + 03Ch]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
lea eax, [edi + edx*4]
pop edi
pop esi
pop ecx
ret
loc_464777:
mov edx, dword ptr [ecx + 014h]
mov ax, word ptr [edx]
add edx, 2
mov dword ptr [ecx + 014h], edx
pop ecx
ret
loc_464785:
mov ax, word ptr [esp]
pop ecx
ret
db 0E4h,090h,090h,090h,090h
.text ends
end
