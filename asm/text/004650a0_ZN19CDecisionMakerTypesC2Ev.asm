.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision10SetDefaultEv:near
extern _ZN9CDecisionC2Ev:near
public _ZN19CDecisionMakerTypesC2Ev
public loc_4650af
public loc_4650c3
.text segment byte public use32 'CODE'
_ZN19CDecisionMakerTypesC2Ev:
push ebx
push esi
mov ebx, ecx
push edi
mov esi, ebx
mov edi, 029h
lea esp, [esp]
loc_4650af:
mov ecx, esi
call near ptr _ZN9CDecisionC2Ev
add esi, 03Ch
dec edi
jne short loc_4650af
mov esi, ebx
mov edi, 029h
loc_4650c3:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_4650c3
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 09Dh,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
