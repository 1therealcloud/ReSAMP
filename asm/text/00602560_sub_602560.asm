.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_602560
public loc_602570
public loc_602582
.text segment byte public use32 'CODE'
_sub_602560:
push esi
push edi
lea esi, [ecx + 8]
mov edi, 8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_602570:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_602582
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_602582:
add esi, 0Ch
dec edi
jne short loc_602570
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
