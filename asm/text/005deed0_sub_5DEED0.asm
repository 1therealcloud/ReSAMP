.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_5DEED0
public loc_5deefc
.text segment byte public use32 'CODE'
_sub_5DEED0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 046Ch]
mov ecx, dword ptr [esi + 0738h]
push edi
and eax, 0FFFFFFDFh
lea edi, [esi + 0738h]
or eax, 010h
test ecx, ecx
mov dword ptr [esi + 046Ch], eax
je short loc_5deefc
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5deefc:
mov ecx, dword ptr [esp + 0Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop edi
mov dword ptr [esi + 0748h], 0
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
