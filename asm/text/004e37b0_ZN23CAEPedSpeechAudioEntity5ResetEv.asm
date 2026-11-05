.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN23CAEPedSpeechAudioEntity21s_nCJMoodOverrideTimeE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern gGlobalSpeechContextNextPlayTime:byte
public _ZN23CAEPedSpeechAudioEntity5ResetEv
public loc_4e37c0
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity5ResetEv:
push ebx
push esi
push edi
mov esi, offset gGlobalSpeechContextNextPlayTime
mov ebx, 0168h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e37c0:
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 01B58h
push 0BB8h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add eax, edi
mov dword ptr [esi], eax
add esp, 8
add esi, 4
dec ebx
jne short loc_4e37c0
pop edi
pop esi
mov dword ptr ds:[_ZN23CAEPedSpeechAudioEntity21s_nCJMoodOverrideTimeE], 0
pop ebx
ret
.text ends
end
