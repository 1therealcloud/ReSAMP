.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncpy:near
public _ZN14COnscreenTimer10AddCounterEjtPct
public loc_44cdd4
public loc_44cdd8
public loc_44cdf0
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer10AddCounterEjtPct:
movzx eax, word ptr [esp + 010h]
imul eax, eax, 044h
push esi
lea esi, [ecx + eax*1 + 040h]
cmp dword ptr [esi], 0
jne short loc_44cdf0
mov eax, dword ptr [esp + 010h]
test eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], ecx
je short loc_44cdd4
db 068h,0Ah,00h,00h,00h ; push 0xa
push eax
lea edx, [esi + 8]
push edx
call near ptr strncpy
add esp, 0Ch
jmp short loc_44cdd8
loc_44cdd4:
mov byte ptr [esi + 8], 0
loc_44cdd8:
mov ax, word ptr [esp + 0Ch]
mov dword ptr [esi + 4], 0
mov word ptr [esi + 012h], ax
mov byte ptr [esi + 03Fh], 1
mov byte ptr [esi + 040h], 3
loc_44cdf0:
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
