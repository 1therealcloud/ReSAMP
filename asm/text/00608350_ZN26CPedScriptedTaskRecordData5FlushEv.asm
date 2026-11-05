.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN26CPedScriptedTaskRecordData5FlushEv
public loc_608364
.text segment byte public use32 'CODE'
_ZN26CPedScriptedTaskRecordData5FlushEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push edi
lea edi, [esi + 0Ch]
je short loc_608364
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_608364:
mov dword ptr [edi], 0
pop edi
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 010h], 3
mov dword ptr [esi], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
