.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed:near
extern _ZNK4CPed7IsAliveEv:near
public sub_5fff30
public loc_5fff4d
public loc_5fff62
.text segment byte public use32 'CODE'
sub_5fff30:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 058Ch]
test eax, eax
push edi
mov edi, ecx
je short loc_5fff4d
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_5fff62
loc_5fff4d:
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_5fff62
push esi
push 2
mov ecx, edi
call near ptr _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed
loc_5fff62:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
