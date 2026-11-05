.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity17ClearMissionAudioEh:near
public _ZN20CAEScriptAudioEntity5ResetEv
public loc_4ec156
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity5ResetEv:
push esi
push edi
mov edi, ecx
xor esi, esi
loc_4ec156:
push esi
mov ecx, edi
call near ptr _ZN20CAEScriptAudioEntity17ClearMissionAudioEh
inc esi
cmp esi, 4
jl short loc_4ec156
mov byte ptr [edi + 07Ch], 0
mov dword ptr [edi + 0110h], 0
mov byte ptr [edi + 07Dh], 0
mov dword ptr [edi + 08Ch], 040000000h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
