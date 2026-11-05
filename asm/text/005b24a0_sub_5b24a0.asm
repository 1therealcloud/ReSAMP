.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public sub_5b24a0
public loc_5b24b0
public loc_5b24c5
.text segment byte public use32 'CODE'
sub_5b24a0:
push esi
push edi
lea esi, [ecx + 0960h]
mov edi, 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b24b0:
mov eax, dword ptr [esi]
test eax, eax
je short loc_5b24c5
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi], 0
loc_5b24c5:
add esi, 4
dec edi
jne short loc_5b24b0
pop edi
pop esi
ret
db 090h,090h
.text ends
end
