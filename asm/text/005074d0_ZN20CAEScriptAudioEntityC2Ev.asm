.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV18CAEDoorAudioEntity:byte
extern _ZTV20CAEScriptAudioEntity:byte
extern _ZTV23CAEExplosionAudioEntity:byte
public _ZN20CAEScriptAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV20CAEScriptAudioEntity
mov dword ptr [eax + 0124h], ecx
mov dword ptr [eax + 0114h], offset _ZTV18CAEDoorAudioEntity
mov dword ptr [eax + 0190h], ecx
mov dword ptr [eax + 0194h], ecx
mov dword ptr [eax + 0198h], ecx
mov dword ptr [eax + 01ACh], ecx
mov dword ptr [eax + 019Ch], offset _ZTV23CAEExplosionAudioEntity
mov byte ptr [eax + 0218h], cl
mov dword ptr [eax + 080h], ecx
mov byte ptr [eax + 07Eh], cl
mov byte ptr [eax + 07Ch], cl
mov dword ptr [eax + 084h], ecx
mov dword ptr [eax + 088h], 03F800000h
mov dword ptr [eax + 0110h], ecx
mov byte ptr [eax + 07Dh], cl
mov dword ptr [eax + 08Ch], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
