.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_4AC370
public loc_4ac385
public loc_4ac399
.text segment byte public use32 'CODE'
_sub_4AC370:
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ac385
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ac385:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4ac399
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 8], 0
loc_4ac399:
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
