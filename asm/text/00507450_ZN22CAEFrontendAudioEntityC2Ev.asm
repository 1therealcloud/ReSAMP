.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV22CAEFrontendAudioEntity:byte
extern _ZTV22CAETwinLoopSoundEntity:byte
public _ZN22CAEFrontendAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN22CAEFrontendAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV22CAEFrontendAudioEntity
mov dword ptr [eax + 0ACh], ecx
mov word ptr [eax + 0124h], cx
mov dword ptr [eax + 013Ch], ecx
mov dword ptr [eax + 0140h], ecx
mov edx, offset _ZTV22CAETwinLoopSoundEntity
mov dword ptr [eax + 09Ch], edx
mov dword ptr [eax + 0154h], ecx
mov dword ptr [eax + 0144h], edx
mov word ptr [eax + 01CCh], cx
mov dword ptr [eax + 01E4h], ecx
mov dword ptr [eax + 01E8h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
