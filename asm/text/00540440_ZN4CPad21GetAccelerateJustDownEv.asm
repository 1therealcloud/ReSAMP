.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPad__CrossJustDown:near
extern CPad__RightStickJustMoved:near
public _ZN4CPad21GetAccelerateJustDownEv
public loc_54045d
public loc_540471
public loc_540474
public loc_540479
public loc_54047e
public loc_540484
.text segment byte public use32 'CODE'
_ZN4CPad21GetAccelerateJustDownEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,034h ; jne 0x54047e
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,028h ; ja 0x54047e
db 0FFh,024h,085h,084h,04h,054h,00h ; jmp dword ptr [eax*4 + 0x540484]
loc_54045d:
cmp word ptr [ecx + 020h], 0
je short loc_540471
cmp word ptr [ecx + 050h], 0
jne short loc_540471
mov eax, 1
ret
loc_540471:
xor eax, eax
ret
loc_540474:
jmp near ptr CPad__CrossJustDown
loc_540479:
jmp near ptr CPad__RightStickJustMoved
loc_54047e:
xor al, al
ret
db 08Dh,049h,00h
loc_540484:
dd offset loc_54045d
db 074h,04h,054h,00h,05Dh,04h,054h,00h,079h,04h,054h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
