.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPedIntelligence__setMeleeAccuracyA
.text segment byte public use32 'CODE'
CPedIntelligence__setMeleeAccuracyA:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 0BCh], eax
ret 4
db 090h,090h,090h
.text ends
end
