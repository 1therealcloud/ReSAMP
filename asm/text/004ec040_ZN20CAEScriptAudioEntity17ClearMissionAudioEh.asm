.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern sub_4efc60:near
public _ZN20CAEScriptAudioEntity17ClearMissionAudioEh
public loc_4ec0b4
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity17ClearMissionAudioEh:
sub esp, 0Ch
push ebx
mov bl, byte ptr [esp + 014h]
cmp bl, 4
push esi
mov esi, ecx
jae short loc_4ec0b4
movzx ax, bl
push 1
mov ecx, offset AESoundManager
add eax, 01Ah
push eax
call near ptr sub_4efc60
movzx eax, bl
lea ecx, [eax + 5]
shl eax, 5
add eax, esi
shl ecx, 5
mov dword ptr [eax + 09Ch], 0
mov dword ptr [esp + 8], 0C47A0000h
mov edx, dword ptr [esp + 8]
add eax, 090h
mov dword ptr [eax], edx
mov dword ptr [ecx + esi*1], 0
mov dword ptr [esp + 0Ch], 0C47A0000h
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0C47A0000h
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
loc_4ec0b4:
pop esi
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
