.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
extern _ZN11CTheScripts14StartNewScriptEPh:near
public _ZN16CStreamedScripts22StartNewStreamedScriptEi
public loc_4708d4
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts22StartNewStreamedScriptEi:
push ebp
mov ebp, dword ptr [esp + 8]
mov edx, ebp
shl edx, 5
push esi
lea esi, [ecx + edx*1]
push edi
mov edi, dword ptr [esi]
xor eax, eax
test edi, edi
je short loc_4708d4
push ebx
push edi
call near ptr _ZN11CTheScripts14StartNewScriptEPh
mov ebx, eax
mov dword ptr [ebx + 010h], edi
mov byte ptr [ebx + 0C7h], 1
mov dl, byte ptr [esi + 4]
inc dl
add ebp, 06676h
push ebp
mov byte ptr [esi + 4], dl
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
add esp, 8
mov eax, ebx
pop ebx
loc_4708d4:
pop edi
pop esi
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
