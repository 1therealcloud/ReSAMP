.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _StrRChr
public loc_80a42b
public loc_80a433
.text segment byte public use32 'CODE'
_StrRChr:
mov ecx, dword ptr [esp + 4]
push ebx
mov bl, byte ptr [esp + 0Ch]
xor eax, eax
loc_80a42b:
mov dl, byte ptr [ecx]
db 03Ah,0D3h ; cmp dl, bl
jne short loc_80a433
mov eax, ecx
loc_80a433:
inc ecx
test dl, dl
jne short loc_80a42b
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
