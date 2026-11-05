.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncpy:near
public _ZN14COnscreenTimer17AddCounterCounterEjjPct
public loc_44ce44
public loc_44ce52
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer17AddCounterCounterEjjPct:
movzx eax, word ptr [esp + 010h]
imul eax, eax, 044h
push esi
lea esi, [eax + ecx*1 + 040h]
cmp dword ptr [esi], 0
jne short loc_44ce52
mov eax, dword ptr [esp + 010h]
test eax, eax
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], edx
je short loc_44ce44
push 0Ah
push eax
lea eax, [esi + 8]
push eax
call near ptr strncpy
add esp, 0Ch
mov word ptr [esi + 012h], 2
mov byte ptr [esi + 03Fh], 1
pop esi
ret 010h
loc_44ce44:
mov byte ptr [esi + 8], 0
mov word ptr [esi + 012h], 2
mov byte ptr [esi + 03Fh], 1
loc_44ce52:
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
