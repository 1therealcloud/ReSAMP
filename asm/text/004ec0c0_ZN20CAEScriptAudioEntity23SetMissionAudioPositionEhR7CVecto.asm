.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAEScriptAudioEntity23SetMissionAudioPositionEhR7CVector
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity23SetMissionAudioPositionEhR7CVector:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [esp + 8]
shl eax, 5
add eax, ecx
push esi
mov esi, dword ptr [edx]
lea ecx, [eax + 090h]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov dword ptr [eax + 09Ch], 0
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
