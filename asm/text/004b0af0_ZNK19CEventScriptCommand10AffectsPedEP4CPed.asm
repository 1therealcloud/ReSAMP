.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public _ZNK19CEventScriptCommand10AffectsPedEP4CPed
public loc_4b0b0d
.text segment byte public use32 'CODE'
_ZNK19CEventScriptCommand10AffectsPedEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_4b0b0d
mov al, byte ptr [esi + 014h]
test al, al
jne short loc_4b0b0d
xor eax, eax
pop esi
ret 4
loc_4b0b0d:
mov eax, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
