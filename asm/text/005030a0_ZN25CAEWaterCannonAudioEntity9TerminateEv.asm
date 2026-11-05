.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound9StopSoundEv:near
public _ZN25CAEWaterCannonAudioEntity9TerminateEv
public loc_5030b0
public loc_5030bb
.text segment byte public use32 'CODE'
_ZN25CAEWaterCannonAudioEntity9TerminateEv:
push esi
push edi
lea esi, [ecx + 090h]
mov edi, 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5030b0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5030bb
call near ptr _ZN8CAESound9StopSoundEv
loc_5030bb:
add esi, 4
dec edi
jne short loc_5030b0
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
