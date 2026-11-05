.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern gRadarTextures:byte
extern unk_ba84a4:byte
extern unk_ba84a8:byte
public _ZN6CRadar19StreamRadarSectionsEii
public loc_584c60
public loc_584c66
public loc_584c96
public loc_584ca3
public loc_584ca5
public loc_584cd5
public loc_584d07
public loc_584d0b
.text segment byte public use32 'CODE'
_ZN6CRadar19StreamRadarSectionsEii:
push ecx
push ebx
push ebp
push esi
xor edx, edx
push edi
mov dword ptr [esp + 010h], edx
mov edi, offset gRadarTextures
loc_584c60:
xor ebx, ebx
xor esi, esi
mov ebp, edi
loc_584c66:
mov ecx, dword ptr [esp + 018h]
lea eax, [ecx - 1]
cmp edx, eax
jl short loc_584cd5
inc ecx
cmp edx, ecx
jg short loc_584cd5
mov eax, dword ptr [esp + 01Ch]
lea ecx, [eax - 1]
cmp ebx, ecx
jl short loc_584cd5
inc eax
cmp ebx, eax
jg short loc_584cd5
xor cl, cl
cmp edi, offset gRadarTextures
mov eax, edx
jge short loc_584c96
xor eax, eax
jmp short loc_584ca3
loc_584c96:
cmp edi, offset unk_ba84a4
jle short loc_584ca5
mov eax, 0Bh
loc_584ca3:
mov cl, 1
loc_584ca5:
test esi, esi
jl short loc_584d0b
cmp esi, 084h
jg short loc_584d0b
test cl, cl
jne short loc_584d0b
add eax, esi
mov eax, dword ptr [eax*4 + gRadarTextures]
cmp eax, -1
je short loc_584d0b
add eax, 04E20h
push 0Ah
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_584d07
loc_584cd5:
cmp edi, offset gRadarTextures
jl short loc_584d0b
cmp edi, offset unk_ba84a4
jg short loc_584d0b
test esi, esi
jl short loc_584d0b
cmp esi, 084h
jg short loc_584d0b
mov eax, dword ptr [ebp]
cmp eax, -1
je short loc_584d0b
add eax, 04E20h
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_584d07:
mov edx, dword ptr [esp + 010h]
loc_584d0b:
add esi, 0Ch
inc ebx
add ebp, 030h
cmp esi, 090h
jl near ptr loc_584c66
inc edx
add edi, 4
cmp edi, offset unk_ba84a8
mov dword ptr [esp + 010h], edx
jl near ptr loc_584c60
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
