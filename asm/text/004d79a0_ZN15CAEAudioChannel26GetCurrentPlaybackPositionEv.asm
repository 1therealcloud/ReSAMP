.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CAEAudioChannel26GetCurrentPlaybackPositionEv
public loc_4d79bf
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannel26GetCurrentPlaybackPositionEv:
push ecx
mov ecx, dword ptr [ecx + 8]
xor eax, eax
test ecx, ecx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
je short loc_4d79bf
mov eax, dword ptr [ecx]
push 0
lea edx, [esp + 4]
push edx
push ecx
call dword ptr [eax + 010h]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
loc_4d79bf:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
