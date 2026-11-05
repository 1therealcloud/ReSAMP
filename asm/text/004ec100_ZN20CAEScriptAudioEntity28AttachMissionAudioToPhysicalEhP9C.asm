.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAEScriptAudioEntity28AttachMissionAudioToPhysicalEhP9CPhysical
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity28AttachMissionAudioToPhysicalEhP9CPhysical:
sub esp, 0Ch
movzx eax, byte ptr [esp + 010h]
shl eax, 5
add eax, ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 09Ch], ecx
db 0C7h,044h,024h,00h,00h,00h,07Ah,0C4h ; mov dword ptr [esp], 0xc47a0000
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
add eax, 090h
mov dword ptr [eax], edx
mov dword ptr [esp + 4], 0C47A0000h
mov ecx, dword ptr [esp + 4]
mov dword ptr [esp + 8], 0C47A0000h
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
add esp, 0Ch
ret 8
db 090h,090h
.text ends
end
