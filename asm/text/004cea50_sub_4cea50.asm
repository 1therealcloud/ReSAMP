.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
public sub_4cea50
public loc_4cea73
.text segment byte public use32 'CODE'
sub_4cea50:
push esi
xor eax, eax
mov esi, ecx
mov ax, word ptr [esi + 02Eh]
shr eax, 0Eh
test al, 1
jne short loc_4cea73
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + 0Ch]
push edx
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
or byte ptr [esi + 02Fh], 040h
loc_4cea73:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
