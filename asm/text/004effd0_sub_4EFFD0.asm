.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern sub_4eff50:near
public _sub_4EFFD0
public loc_4efff4
.text segment byte public use32 'CODE'
_sub_4EFFD0:
push ebx
push esi
push edi
push -1
mov esi, ecx
call near ptr sub_4eff50
mov ecx, dword ptr [esi + 8]
lea edi, [esi + 8]
xor ebx, ebx
cmp ecx, ebx
mov word ptr [esi + 058h], bx
je short loc_4efff4
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], ebx
loc_4efff4:
pop edi
mov word ptr [esi + 05Eh], bx
mov word ptr [esi + 05Ch], bx
pop esi
pop ebx
ret
.text ends
end
