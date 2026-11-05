.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN15CAESoundManager5ResetEv
public loc_4ef4e0
public loc_4ef4ff
.text segment byte public use32 'CODE'
_ZN15CAESoundManager5ResetEv:
push esi
push edi
lea esi, [ecx + 0Ch]
mov edi, 012Ch
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4ef4e0:
cmp word ptr [esi + 050h], 0
je short loc_4ef4ff
mov ecx, dword ptr [esi]
test ecx, ecx
mov word ptr [esi + 060h], 1
je short loc_4ef4ff
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ef4ff:
add esi, 074h
dec edi
jne short loc_4ef4e0
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
