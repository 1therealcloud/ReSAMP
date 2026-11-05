.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CAEAudioChannel20SetOriginalFrequencyEj
public loc_4d7a8f
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannel20SetOriginalFrequencyEj:
push esi
push edi
movzx edi, word ptr [esp + 0Ch]
mov esi, ecx
cmp dword ptr [esi + 03Ch], edi
je short loc_4d7a8f
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esi + 03Ch], edi
je short loc_4d7a8f
mov ecx, dword ptr [eax]
push edi
push eax
call dword ptr [ecx + 044h]
loc_4d7a8f:
mov dword ptr [esi + 040h], edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
