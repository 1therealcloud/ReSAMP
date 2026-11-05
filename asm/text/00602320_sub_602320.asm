.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_602320
public loc_602330
public loc_60233c
.text segment byte public use32 'CODE'
_sub_602320:
push esi
push edi
lea esi, [ecx + 0288h]
mov edi, 3
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_602330:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_60233c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_60233c:
mov dword ptr [esi], 0
add esi, 4
dec edi
jne short loc_602330
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
