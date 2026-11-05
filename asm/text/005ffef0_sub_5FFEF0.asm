.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed:near
extern _ZNK4CPed7IsAliveEv:near
public _sub_5FFEF0
public loc_5fff0d
.text segment byte public use32 'CODE'
_sub_5FFEF0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_5fff0d
push edi
push 1
mov ecx, esi
call near ptr _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed
loc_5fff0d:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
