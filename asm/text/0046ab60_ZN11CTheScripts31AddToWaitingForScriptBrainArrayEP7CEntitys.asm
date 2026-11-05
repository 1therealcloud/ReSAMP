.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts29EntitiesWaitingForScriptBrainE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_a476b4:byte
public _ZN11CTheScripts31AddToWaitingForScriptBrainArrayEP7CEntitys
public loc_46ab6c
public loc_46ab7e
public loc_46ab82
public loc_46abae
.text segment byte public use32 'CODE'
_ZN11CTheScripts31AddToWaitingForScriptBrainArrayEP7CEntitys:
mov ecx, dword ptr [esp + 4]
push esi
or esi, 0FFFFFFFFh
xor eax, eax
lea ebx, [ebx]
loc_46ab6c:
movsx edx, ax
mov edx, dword ptr [edx*8 + _ZN11CTheScripts29EntitiesWaitingForScriptBrainE]
test edx, edx
jne short loc_46ab7e
mov esi, eax
jmp short loc_46ab82
loc_46ab7e:
cmp edx, ecx
je short loc_46abae
loc_46ab82:
inc eax
cmp ax, 096h
jl short loc_46ab6c
test si, si
jl short loc_46abae
movsx esi, si
shl esi, 3
lea eax, [esi + _ZN11CTheScripts29EntitiesWaitingForScriptBrainE]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ax, word ptr [esp + 0Ch]
mov word ptr [esi + unk_a476b4], ax
loc_46abae:
pop esi
ret
xchg esp, eax
push 040h
db 0C7h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
