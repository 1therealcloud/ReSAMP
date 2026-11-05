.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore19RequestIplAndIgnoreEi
public loc_405868
public loc_405871
.text segment byte public use32 'CODE'
_ZN9CIplStore19RequestIplAndIgnoreEi:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
push esi
jns short loc_405868
xor esi, esi
jmp short loc_405871
loc_405868:
mov edx, dword ptr [ecx]
mov esi, eax
imul esi, esi, 034h
add esi, edx
loc_405871:
add eax, 062A7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
mov byte ptr [esi + 02Fh], 1
mov byte ptr [esi + 030h], 0
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
