.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _StrChr
public loc_80a40b
public loc_80a418
.text segment byte public use32 'CODE'
_StrChr:
mov dl, byte ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
xor esi, esi
loc_80a40b:
mov cl, byte ptr [eax]
db 03Ah,0CAh ; cmp cl, dl
je short loc_80a418
inc eax
test cl, cl
jne short loc_80a40b
mov eax, esi
loc_80a418:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
